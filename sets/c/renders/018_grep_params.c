#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>
#include <errno.h>
#include <ctype.h>
#include <sys/stat.h>
#include <sys/stat.h>
#include <fnmatch.h>
#include <uu_run.h>
/* checked strdup (P1 OOM policy): fail-stop, never NULL-on-OOM */
static char *_sh_xstrdup(const char *s) {
  char *p = strdup(s);
  if (s && !p) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
  return p;
}

/* in-place store (SH2_NO_SSET=1 keeps the legacy _old temp-swap):
 * the legacy store freed the old buffer, so nothing may legally alias
 * it — copying into it when the new value fits skips a malloc/free
 * pair; memmove covers src aliasing the buffer (self-ref RHS).
 * (sh2-perf: the fit test is strnlen-capped at n-1 — the verdict
 * `strlen(old)+1 >= n` needs only that the first n-1 bytes hold no
 * NUL, so the scan stops at n-1 = strlen(src) instead of walking
 * the whole old buffer: the demo's #1 strlen-byte site.)
 * SH2_NO_SCANFIX=1 restores the strlen(old) form.)
 */
static inline void _sh_sset(char **slot, const char *src) {
  char *old = *slot;
  if (old && src) { size_t n = strlen(src) + 1; if (strnlen(old, n - 1) == n - 1) { memmove(old, src, n); return; } }
  char *p = _sh_xstrdup((char*)(src ? src : ""));
  free(old);
  *slot = p;
}

/* fast atoll: same text -> same value as strtoll (leading
 * whitespace, optional sign, digits, stop at the first other
 * byte, 0 when there are none); 19+ digits go to atoll so the
 * overflow result is libc's too. SH2_NO_ATOI_FAST=1 restores
 * plain atoll. */
static inline long long _sh_atoi(const char *s) {
  const unsigned char *p = (const unsigned char *)(s ? s : "");
  int neg = 0, nd = 0;
  unsigned long long v = 0;
  while (*p == ' ' || (*p >= 9 && *p <= 13)) p++;
  if (*p == '+' || *p == '-') { neg = (*p == '-'); p++; }
  if (*p < '0' || *p > '9') return 0;
  do {
    if (++nd > 18) return atoll(s);
    v = v * 10 + (unsigned long long)(*p - '0');
  } while (*++p >= '0' && *p <= '9');
  return neg ? -(long long)v : (long long)v;
}
#define atoll _sh_atoi


char IFS[256] = " \t\n"; /* bash's startup IFS */
typedef struct { char *p; size_t cap; } _sh_vbuf;
static inline char *_sh_vgrow(_sh_vbuf *b, size_t need) {
  if (need <= b->cap && b->p) return b->p;
  size_t ncap = b->cap ? b->cap : 256;
  while (ncap < need) ncap *= 2;
  char *np = (char*)realloc(b->p, ncap);
  if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
  b->p = np; b->cap = ncap;
  return np;
}
/* sh2 runtime: exit-status register + shell-out helpers */
static int _sh_rc;
#define SH2_ARENA_CAP (256 * 1024)
typedef struct { char buf[SH2_ARENA_CAP]; size_t used; } _sh_arena;
static char *_sh_adup(_sh_arena *a, const char *s) {
  size_t n = strlen(s) + 1;
  if (a->used + n > SH2_ARENA_CAP) return _sh_xstrdup(s);
  char *r = a->buf + a->used; memcpy(r, s, n); a->used += n; return r;
}
static inline void _sh_arena_reset(_sh_arena *a) { a->used = 0; }
typedef struct { char *p; } _sh_mstr;
static inline void _sh_mstr_set(_sh_mstr *v, const char *val) {
  free(v->p);
  v->p = val ? _sh_xstrdup(val) : NULL;
}
static const char *_sh_mstr_get(const _sh_mstr *v) {
  return (v->p) ? v->p : "";
}
static char *_sh_cmd = 0; static size_t _sh_cap = 0;
static char *_sh_wb = 0; static size_t _sh_wcap = 0;
static char *_sh_wrap = 0; static size_t _sh_wrapcap = 0;
static inline void _sh_grow(char **b, size_t *cap, size_t need) {
  if (need <= *cap) return;
  *cap = need * 2;
  char *np = (char*)realloc(*b, *cap);
  if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
  *b = np;
}
static inline void _sh_add(const char *s) {
  size_t l = _sh_cmd ? strlen(_sh_cmd) : 0, n = strlen(s);
  _sh_grow(&_sh_cmd, &_sh_cap, l + n + 1);
  if (_sh_cmd) memcpy(_sh_cmd + l, s, n + 1);
}
static inline void _sh_addc(char c) {
  size_t l = _sh_cmd ? strlen(_sh_cmd) : 0;
  _sh_grow(&_sh_cmd, &_sh_cap, l + 2);
  _sh_cmd[l] = c; _sh_cmd[l + 1] = 0;
}
static inline void _sh_reset(void) { _sh_grow(&_sh_cmd, &_sh_cap, 1); _sh_cmd[0] = 0; }
static inline void _sh_wb_add(const char *s) {
  size_t l = _sh_wb ? strlen(_sh_wb) : 0, n = strlen(s);
  _sh_grow(&_sh_wb, &_sh_wcap, l + n + 1);
  if (_sh_wb) memcpy(_sh_wb + l, s, n + 1);
}
static inline void _sh_wb_reset(void) { _sh_grow(&_sh_wb, &_sh_wcap, 1); _sh_wb[0] = 0; }
typedef struct { const char *p; size_t idx; } _sh_sline;
static int _sh_numkey_cmp(const char *a, const char *b) {
  while (*a == ' ' || *a == '\t') a++;
  while (*b == ' ' || *b == '\t') b++;
  int sa = 1, sb = 1;
  if (*a == '-') { sa = -1; a++; }
  if (*b == '-') { sb = -1; b++; }
  while (*a == '0') a++;
  while (*b == '0') b++;
  const char *ia = a; while (*a >= '0' && *a <= '9') a++;
  const char *ib = b; while (*b >= '0' && *b <= '9') b++;
  size_t la = (size_t)(a - ia), lb = (size_t)(b - ib);
  const char *fa = 0, *fb = 0; size_t lfa = 0, lfb = 0;
  if (*a == '.') { a++; fa = a; while (*a >= '0' && *a <= '9') a++; lfa = (size_t)(a - fa); }
  if (*b == '.') { b++; fb = b; while (*b >= '0' && *b <= '9') b++; lfb = (size_t)(b - fb); }
  int za = 1, zb = 1, k;
  for (k = 0; (size_t)k < la; k++) if (ia[k] != '0') za = 0;
  for (k = 0; (size_t)k < lb; k++) if (ib[k] != '0') zb = 0;
  for (k = 0; (size_t)k < lfa; k++) if (fa[k] != '0') za = 0;
  for (k = 0; (size_t)k < lfb; k++) if (fb[k] != '0') zb = 0;
  if (za && zb) return 0;
  if (za) return -sb; if (zb) return sa;
  if (sa != sb) return sa > sb ? 1 : -1;
  int m = 0;
  if (la != lb) m = la > lb ? 1 : -1;
  else if ((m = memcmp(ia, ib, la)) != 0) m = m > 0 ? 1 : -1;
  else {
    size_t fl = lfa > lfb ? lfa : lfb, f;
    for (f = 0; f < fl; f++) {
      int da = f < lfa ? fa[f] - '0' : 0;
      int db = f < lfb ? fb[f] - '0' : 0;
      if (da != db) { m = da > db ? 1 : -1; break; }
    }
  }
  return sa > 0 ? m : -m;
}
static long long *_sh_sj_keys = 0;
static size_t _sh_sj_keycap;
static int _sh_sj_fast;
static int _sh_sline_cmp(const void *pa, const void *pb) {
  const _sh_sline *a = (const _sh_sline *)pa, *b = (const _sh_sline *)pb;
  int m;
  if (_sh_sj_fast) {
    long long x = _sh_sj_keys[a->idx], y = _sh_sj_keys[b->idx];
    m = x < y ? -1 : x > y ? 1 : 0;
  } else m = _sh_numkey_cmp(a->p, b->p);
  if (m != 0) return m;
  return a->idx < b->idx ? -1 : a->idx > b->idx ? 1 : 0;
}
/* canonical plain integer fitting i64? (blanks, one '-',
   digits, blanks — anything else, including '+', '.', or
   overflow, fails so the general path handles it) */
static int _sh_parse_i64(const char *s, long long *out) {
  while (*s == ' ' || *s == '\t') s++;
  int neg = 0;
  if (*s == '-') { neg = 1; s++; }
  if (*s < '0' || *s > '9') return 0;
  unsigned long long mag = 0;
  while (*s >= '0' && *s <= '9') {
    unsigned d = (unsigned)(*s - '0');
    if (mag > (ULLONG_MAX - d) / 10) return 0;
    mag = mag * 10 + d; s++;
  }
  while (*s == ' ' || *s == '\t') s++;
  if (*s != 0) return 0;
  if (!neg) {
    if (mag > (unsigned long long)LLONG_MAX) return 0;
    *out = (long long)mag;
  } else {
    if (mag > (unsigned long long)LLONG_MAX + 1ULL) return 0;
    *out = (mag == (unsigned long long)LLONG_MAX + 1ULL) ? LLONG_MIN : -(long long)mag;
  }
  return 1;
}
static char *_sh_sorted_join(_sh_vbuf *d, char **a, size_t n) {
  static _sh_vbuf _sj = {0, 0};
  static _sh_sline *_sj_ln = 0; static size_t _sj_lncap = 0;
  size_t i, ln = 0;
  char *dp = _sh_vgrow(d, 1); dp[0] = 0;
  _sh_vgrow(&_sj, 1); _sj.p[0] = 0;
  size_t tot = 1, pos = 0;
  for (i = 0; i < n; i++) tot += (a[i] ? strlen(a[i]) : 0) + 1;
  _sh_vgrow(&_sj, tot);
  for (i = 0; i < n; i++) {
    const char *s = a[i] ? a[i] : "";
    size_t l = strlen(s);
    memcpy(_sj.p + pos, s, l); pos += l;
    _sj.p[pos++] = '\n';
  }
  _sj.p[pos] = 0;
  /* split on '\n', NUL-terminating the scratch (the array is

     never mutated); then drop the post-terminator artifact

     piece so [a] and [a, ""] come out as [a] and [a, ""]:
     printf '%s\n' "a" emits "a\n" (one line), while "a\n"\n
     (element with trailing newline) emits lines "a" and "". */
  i = 0;
  while (i <= pos) {
    size_t j = i;
    while (j < pos && _sj.p[j] != '\n') j++;
    _sj.p[j] = 0;
    if (ln + 1 >= _sj_lncap) {
      size_t nc = _sj_lncap ? _sj_lncap * 2 : 64;
      while (nc < ln + 1) nc *= 2;
      _sh_sline *np = (_sh_sline *)realloc(_sj_ln, nc * sizeof *_sj_ln);
      if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
      _sj_ln = np; _sj_lncap = nc;
    }
    _sj_ln[ln].p = _sj.p + i; _sj_ln[ln].idx = ln;
    ln++;
    i = j + 1;
  }
  if (ln > 0) ln--; /* post-terminator artifact */
  /* tier: every line a canonical plain i64 int? Then
     parse-once keys + trivial compare (no GMP, no per-
     comparison parsing). Otherwise the general string
     path above (mpq can't parse sort keys anyway: it
     rejects every decimal point). */
  _sh_sj_fast = 1;
  size_t kk;
  for (kk = 0; kk < ln; kk++) {
    if (_sh_sj_keycap <= kk) {
      size_t nc = _sh_sj_keycap ? _sh_sj_keycap * 2 : 64;
      while (nc <= kk) nc *= 2;
      long long *np = (long long *)realloc(_sh_sj_keys, nc * sizeof *_sh_sj_keys);
      if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
      _sh_sj_keys = np; _sh_sj_keycap = nc;
    }
    if (!_sh_parse_i64(_sj_ln[kk].p, &_sh_sj_keys[kk])) { _sh_sj_fast = 0; break; }
  }
  if (ln > 0) qsort(_sj_ln, ln, sizeof *_sj_ln, _sh_sline_cmp);
  size_t dn = 0, k;
  _sh_vgrow(d, 1);
  for (k = 0; k < ln; k++) {
    int same;
    if (k == 0) same = 0;
    else if (_sh_sj_fast) same = (_sh_sj_keys[_sj_ln[k].idx] == _sh_sj_keys[_sj_ln[k-1].idx]);
    else same = (_sh_numkey_cmp(_sj_ln[k].p, _sj_ln[k-1].p) == 0);
    if (k > 0 && same) continue;
    size_t l = strlen(_sj_ln[k].p);
    _sh_vgrow(d, dn + (dn ? 2 : 0) + l + 1);
    if (dn) { d->p[dn++] = ','; d->p[dn++] = ' '; }
    memcpy(d->p + dn, _sj_ln[k].p, l); dn += l;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
  return d->p;
}
/* append s as ONE shell word (single-quoted, so no re-expansion) */
static inline void _sh_word(const char *s) {
  _sh_add(" '");
  for (const char *p = s; *p; p++) {
    if (*p == '\'') _sh_add("'\"'\"'"); else _sh_addc(*p);
  }
  _sh_addc('\'');
}
/* append raw text (no quoting) - for already-shell-safe pieces */
static inline void _sh_addraw(const char *s) { _sh_add(" "); _sh_add(s); }
/* buffer-parameterized variants (capture sites' private buffers) */
static inline void _sh_badd(char **b, size_t *cap, const char *s) {
  size_t l = *b ? strlen(*b) : 0, n = strlen(s);
  _sh_grow(b, cap, l + n + 1);
  if (*b) memcpy(*b + l, s, n + 1);
}
static inline void _sh_baddc(char **b, size_t *cap, char c) {
  size_t l = *b ? strlen(*b) : 0;
  _sh_grow(b, cap, l + 2);
  if (*b) { (*b)[l] = c; (*b)[l + 1] = 0; }
}
static inline void _sh_bres(char **b, size_t *cap) { _sh_grow(b, cap, 1); if (*b) (*b)[0] = 0; }
static inline void _sh_bword(char **b, size_t *cap, const char *s) {
  _sh_badd(b, cap, " '");
  for (const char *p = s; *p; p++) {
    if (*p == '\'') _sh_badd(b, cap, "'\"'\"'"); else _sh_baddc(b, cap, *p);
  }
  _sh_baddc(b, cap, '\'');
}
static inline void _sh_idx_init(char **b, size_t *cap, const char *name, char **a, size_t n) {
  _sh_badd(b, cap, " "); _sh_badd(b, cap, name); _sh_badd(b, cap, "=(");
  for (size_t i = 0; i < n; i++) if (a[i]) _sh_bword(b, cap, a[i]);
  _sh_badd(b, cap, ")");
}
static inline void _sh_idx_init_ll(char **b, size_t *cap, const char *name, const long long *a, const unsigned char *pres, size_t n) {
  _sh_badd(b, cap, " "); _sh_badd(b, cap, name); _sh_badd(b, cap, "=(");
  for (size_t i = 0; i < n; i++) {
    if (pres && !pres[i]) continue;
    char ent[40]; snprintf(ent, sizeof ent, "[%zu]=%lld ", i, a[i]); _sh_badd(b, cap, ent);
  }
  _sh_badd(b, cap, ")");
}
/* single-quote append WITHOUT the leading space (assoc [k]=v pairs) */
static inline void _sh_baddq(char **b, size_t *cap, const char *s) {
  _sh_badd(b, cap, "'");
  for (const char *p = s; *p; p++) {
    if (*p == '\'') _sh_badd(b, cap, "'\"'\"'"); else _sh_baddc(b, cap, *p);
  }
  _sh_baddc(b, cap, '\'');
}
static inline void _sh_baddqn(char **b, size_t *cap, const char *s) {
  if (!s) return;
  if (!strchr(s, '\n')) { _sh_badd(b, cap, s); return; }
  _sh_badd(b, cap, "'");
  for (const char *p = s; *p; p++) {
    if (*p == '\'') _sh_badd(b, cap, "'\"'\"'"); else _sh_baddc(b, cap, *p);
  }
  _sh_baddc(b, cap, '\'');
}
static inline void _sh_addqn(const char *s) {
  if (!s) return;
  if (!strchr(s, '\n')) { _sh_add(s); return; }
  _sh_add("'");
  for (const char *p = s; *p; p++) {
    if (*p == '\'') _sh_add("'\"'\"'"); else _sh_addc(*p);
  }
  _sh_addc('\'');
}
static inline void _sh_assoc_init(char **b, size_t *cap, const char *name, char **k, char **v, size_t n) {
  _sh_badd(b, cap, " "); _sh_badd(b, cap, name); _sh_badd(b, cap, "=(");
  for (size_t i = 0; i < n; i++) {
    if (!k[i]) continue;
    if (i > 0) _sh_badd(b, cap, " ");
    _sh_badd(b, cap, "["); _sh_baddq(b, cap, k[i]); _sh_badd(b, cap, "]=");
    _sh_baddq(b, cap, v[i] ? v[i] : "");
  }
  _sh_badd(b, cap, ")");
}
static inline void _sh_arr_set(char **a, size_t *len, size_t cap, long long i, const char *v) {
  if (i < 0 || !v) return;
  if (i >= (long long)cap) { fprintf(stderr, "sh2c: capacity exceeded\n"); exit(127); }
  { char *_nv = (char*)_sh_xstrdup(v); free(a[i]); a[i] = _nv; }
  if ((size_t)(i + 1) > *len) *len = (size_t)(i + 1);
}
static char *_sh_trash[64];
static int _sh_trashn;
static inline void _sh_defer_free(char *p) {
  if (!p) return;
  if (_sh_trashn < 64) { _sh_trash[_sh_trashn++] = p; return; }
  free(p);
}
static inline void _sh_flush_trash(void) {
  while (_sh_trashn > 0) free(_sh_trash[--_sh_trashn]);
}
static inline void _sh_arr_take(char **a, size_t *len, size_t cap, long long i, const char *v) {
  if (i < 0 || !v) return;
  if (i >= (long long)cap) { fprintf(stderr, "sh2c: capacity exceeded\n"); exit(127); }
  { char *_nv = (char*)_sh_xstrdup(v); _sh_defer_free(a[i]); a[i] = _nv; }
  if ((size_t)(i + 1) > *len) *len = (size_t)(i + 1);
}
static inline void _sh_assoc_set(char **k, char **v, size_t *n, size_t cap, const char *key, const char *val) {
  if (!key) return;
  for (size_t i = 0; i < *n; i++)
    if (k[i] && strcmp(k[i], key) == 0) { char *_nv = (char*)_sh_xstrdup(val ? val : ""); free(v[i]); v[i] = _nv; return; }
  if (*n < cap) { k[*n] = (char*)_sh_xstrdup(key); v[*n] = (char*)_sh_xstrdup(val ? val : ""); (*n)++; }
  else { fprintf(stderr, "sh2c: capacity exceeded\n"); exit(127); }
}
static inline void _sh_assoc_take(char **k, char **v, size_t *n, size_t cap, const char *key, const char *val) {
  if (!key) return;
  for (size_t i = 0; i < *n; i++)
    if (k[i] && strcmp(k[i], key) == 0) { char *_nv = (char*)_sh_xstrdup(val ? val : ""); _sh_defer_free(v[i]); v[i] = _nv; return; }
  if (*n < cap) { k[*n] = (char*)_sh_xstrdup(key); v[*n] = (char*)_sh_xstrdup(val ? val : ""); (*n)++; }
  else { fprintf(stderr, "sh2c: capacity exceeded\n"); exit(127); }
}
static inline void _sh_join_arr(_sh_vbuf *d, char **a, size_t n) {
  size_t dn = 0; int _f = 1;
  for (size_t i = 0; i < n; i++) {
    if (!a[i]) continue;
    if (_f) { _f = 0; } else { _sh_vgrow(d, dn + 2); d->p[dn++] = ' '; }
    for (const char *s = a[i]; *s; s++) { _sh_vgrow(d, dn + 2); d->p[dn++] = *s; }
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static inline void _sh_join_arr_sep(_sh_vbuf *d, char **a, size_t n, char sep) {
  size_t dn = 0; int _f = 1;
  for (size_t i = 0; i < n; i++) {
    if (!a[i]) continue;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    for (const char *s = a[i]; *s; s++) { _sh_vgrow(d, dn + 2); d->p[dn++] = *s; }
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
/* ${arr[@]:off:len} — an ELEMENT slice of the store */
static inline void _sh_join_arr_rng(_sh_vbuf *d, char **a, size_t n, long long off, long long len, char sep) {
  /* bash (MEASURED 2026-11-05, (off,len) grid over four sparse shapes):
     the OFFSET is a SLOT INDEX (negative counts slots back from
     last_index+1), but the LENGTH counts PRESENT ELEMENTS -- the
     window starts at that slot and scans forward, skipping holes
     WITHOUT spending the length. a=(a b c); a[5]=z gives
     ${a[*]:1:3}=b c z and :0:2=a b; a[3]=x; a[7]=y gives :0:2=x y.
     Out-of-range offset -> EMPTY, never a clamped slice;
     array len<0 -> expansion error, no value */
  long long b = off < 0 ? ((off < -(long long)n) ? -1 : (long long)n + off) : off;
  if (b < 0 || b >= (long long)n) { _sh_vgrow(d, 1); d->p[0] = 0; return; }
  if (len < 0) { fprintf(stderr, "%lld: substring expression < 0\n", len); exit(1); }
  size_t dn = 0; int _f = 1; long long taken = 0;
  for (size_t i = (size_t)b; i < n; i++) {
    if (!a[i]) continue;
    if (taken >= len) break;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    for (const char *s = a[i]; *s; s++) { _sh_vgrow(d, dn + 2); d->p[dn++] = *s; }
    taken++;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static inline void _sh_join_keys(_sh_vbuf *d, char **k, size_t n, char sep) {
  size_t dn = 0; int _f = 1;
  for (size_t i = 0; i < n; i++) {
    if (!k[i]) continue;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    for (const char *s = k[i]; *s; s++) { _sh_vgrow(d, dn + 2); d->p[dn++] = *s; }
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static inline void _sh_join_ikind(_sh_vbuf *d, char **a, size_t n, char sep) {
  size_t dn = 0; int _f = 1;
  for (size_t i = 0; i < n; i++) {
    if (!a[i]) continue;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    char _b[24]; int _l = snprintf(_b, sizeof _b, "%zu", i);
    for (int _j = 0; _j < _l; _j++) { _sh_vgrow(d, dn + 2); d->p[dn++] = _b[_j]; }
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static inline void _sh_join_idx(_sh_vbuf *d, const unsigned char *s, size_t n, char sep) {
  size_t dn = 0; int _f = 1;
  for (size_t i = 0; i < n; i++) {
    if (s && !s[i]) continue;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    char _b[24]; int _l = snprintf(_b, sizeof _b, "%zu", i);
    for (int _j = 0; _j < _l; _j++) { _sh_vgrow(d, dn + 2); d->p[dn++] = _b[_j]; }
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static long long *_sh_sij_keys = 0; static size_t _sh_sij_keycap = 0;
static int _sh_sij_cmp(const void *pa, const void *pb) {
  size_t a = *(const size_t *)pa, b = *(const size_t *)pb;
  long long x = _sh_sij_keys[a], y = _sh_sij_keys[b];
  if (x != y) return x < y ? -1 : 1;
  return a < b ? -1 : a > b;
}
static inline void _sh_sorted_int_join(_sh_vbuf *d, char **a, size_t n) {
  static size_t *_sh_sij_ix = 0; static size_t _sh_sij_ixcap = 0;
  size_t i;
  char *dp = _sh_vgrow(d, 1); dp[0] = 0;
  if (_sh_sij_keycap < n) {
    size_t nc = _sh_sij_keycap ? _sh_sij_keycap : 64;
    while (nc < n) nc *= 2;
    long long *np = (long long *)realloc(_sh_sij_keys, nc * sizeof *_sh_sij_keys);
    if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
    _sh_sij_keys = np; _sh_sij_keycap = nc;
  }
  if (_sh_sij_ixcap < n) {
    size_t nc = _sh_sij_ixcap ? _sh_sij_ixcap : 64;
    while (nc < n) nc *= 2;
    size_t *np = (size_t *)realloc(_sh_sij_ix, nc * sizeof *_sh_sij_ix);
    if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
    _sh_sij_ix = np; _sh_sij_ixcap = nc;
  }
  for (i = 0; i < n; i++) { _sh_sij_keys[i] = atoll(a[i] ? a[i] : "0"); _sh_sij_ix[i] = i; }
  if (n > 0) qsort(_sh_sij_ix, n, sizeof *_sh_sij_ix, _sh_sij_cmp);
  size_t dn = 0, k;
  for (k = 0; k < n; k++) {
    size_t j = _sh_sij_ix[k];
    if (k > 0 && _sh_sij_keys[j] == _sh_sij_keys[_sh_sij_ix[k-1]]) continue;
    const char *s = a[j] ? a[j] : "";
    size_t l = strlen(s);
    _sh_vgrow(d, dn + (dn ? 2 : 0) + l + 1);
    if (dn) { d->p[dn++] = ','; d->p[dn++] = ' '; }
    memcpy(d->p + dn, s, l); dn += l;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static long long *_sh_sij_i64_v = 0;
static int _sh_sij_i64_cmp(const void *pa, const void *pb) {
  size_t a = *(const size_t *)pa, b = *(const size_t *)pb;
  long long x = _sh_sij_i64_v[a], y = _sh_sij_i64_v[b];
  if (x != y) return x < y ? -1 : 1;
  return a < b ? -1 : a > b;
}
static inline void _sh_sorted_inti64_join(_sh_vbuf *d, long long *a, size_t n) {
  static size_t *_sh_sij_ix = 0; static size_t _sh_sij_ixcap = 0;
  size_t i;
  char *dp = _sh_vgrow(d, 1); dp[0] = 0;
  if (_sh_sij_ixcap < n) {
    size_t nc = _sh_sij_ixcap ? _sh_sij_ixcap : 64;
    while (nc < n) nc *= 2;
    size_t *np = (size_t *)realloc(_sh_sij_ix, nc * sizeof *_sh_sij_ix);
    if (!np) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
    _sh_sij_ix = np; _sh_sij_ixcap = nc;
  }
  _sh_sij_i64_v = a;
  for (i = 0; i < n; i++) _sh_sij_ix[i] = i;
  if (n > 0) qsort(_sh_sij_ix, n, sizeof *_sh_sij_ix, _sh_sij_i64_cmp);
  size_t dn = 0, k;
  for (k = 0; k < n; k++) {
    size_t j = _sh_sij_ix[k];
    if (k > 0 && a[j] == a[_sh_sij_ix[k-1]]) continue;
    char _s[32];
    snprintf(_s, sizeof _s, "%lld", (long long)a[j]);
    size_t l = strlen(_s);
    _sh_vgrow(d, dn + (dn ? 2 : 0) + l + 1);
    if (dn) { d->p[dn++] = ','; d->p[dn++] = ' '; }
    memcpy(d->p + dn, _s, l); dn += l;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
/* wrap the built command as `bash -c '<cmd>'` (single-quote escaped).
   Seed the child's `$?` from `_sh_rc`: a fresh `bash -c` starts at 0,
   but the logical shell's status is the parent's, so a shell-out
   after `false` must see 1 (`(exit N);` sets `$?` for the child's
   first command, as in the same shell) */
static inline void _sh_wrap_cmd(const char *cmd) {
  char _rcpre[32];
  snprintf(_rcpre, sizeof _rcpre, "(exit %d); ", _sh_rc);
  size_t n = strlen(cmd), pn = strlen(_rcpre), need = (n + pn) * 2 + 16;
  _sh_grow(&_sh_wrap, &_sh_wrapcap, need);
  char *p = _sh_wrap; strcpy(p, "bash -c '"); p += 9;
  memcpy(p, _rcpre, pn); p += pn;
  for (const char *c = cmd; *c; c++) {
    if (*c == '\'') { memcpy(p, "'\"'\"'", 5); p += 5; }
    else *p++ = *c;
  }
  *p++ = '\''; *p = 0;
}
/* `echo`/`:`, or `xxd -r -p IN`, with one `>`/`>>` redirect, run in
 * process (see the emit site). Returns 0 with _sh_rc set when the
 * command was a recognised shape, -1 otherwise — the caller then runs
 * system() unchanged. */
/* nibble table for the `xxd -r -p` decode: 0-15 nibble, 0xFF
 * separator whitespace, 0xFE any other byte (resets a half
 * pair, like xxd). */
static const unsigned char _sh_hexv[256] = {
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xff, 0xff, 0xfe, 0xfe, 0xff, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xff, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
  0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe, 0xfe,
};
static void _sh_fa(char **b, size_t *cap, size_t *len, const char *s, size_t n) {
  _sh_grow(b, cap, *len + n + 1);
  memcpy(*b + *len, s, n);
  *len += n;
  (*b)[*len] = 0;
}
static int _sh_echo_fast(const char *cmd) {
  char *w = 0, *a = 0, *t = 0;
  size_t wcap = 0, acap = 0, tcap = 0, wl = 0, al = 0, tl = 0;
  int nredir = 0, append = 0, nwords = 0, tgt = 0, bad = 0, seg = 0;
  const char *p = cmd;
  size_t vl;
  int is_echo, is_colon;
  FILE *f;
  if (!cmd || !*cmd) return -1;
  while (!bad) {
    while (*p == ' ' || *p == '\t') p++;
    if (!*p) break;
    /* a raw newline is a COMMAND SEPARATOR to the shell, never more
     * whitespace — falling back here keeps two commands from merging */
    if (*p == '\n') { bad = 1; break; }
    if (*p == '>') {
      /* `word>file` IS a plain redirect — bash splits the word at the `>`
       * too. The one glued form that is not is an fd number: `echo hi
       * 2>/dev/null` would otherwise take the `2` as an echo argument and
       * redirect the payload to /dev/null instead of discarding stderr.
       * So a glued `>` is refused only when the word it ends is all
       * digits. This backend's own word emitter separates the two with a
       * space (`_sh_addraw` prepends one), so the rule never fires on its
       * output — it exists for a raw concat (`_sh_add(">")`) and for any
       * other producer of the text. */
      if (p > cmd && p[-1] != ' ' && p[-1] != '\t' && wl > 0 && w) {
        size_t di = 0;
        while (di < wl && w[di] >= '0' && w[di] <= '9') di++;
        if (di == wl) { bad = 1; break; }
      }
      if (p[1] == '>') { p += 2; append = 1; } else { p += 1; append = 0; }
      if (*p == '>' || *p == '&' || *p == '<') { bad = 1; break; }
      if (++nredir > 1) { bad = 1; break; }
      tgt = 1;
      continue;
    }
    if (*p == '<' || *p == '&' || *p == '|' || *p == ';' || *p == '`' ||
        *p == '(' || *p == ')') { bad = 1; break; }
    /* one word = one or more ADJACENT segments (`'/a/' "$b" -c`) */
    wl = 0; seg = 0;
    if (w) w[0] = 0;
    for (;;) {
      if (*p == '\'') {
        const char *q = strchr(++p, '\'');
        if (!q) { bad = 1; break; }
        _sh_fa(&w, &wcap, &wl, p, (size_t)(q - p));
        p = q + 1; seg = 1;
      } else if (*p == '"') {
        int closed = 0;
        p++;
        while (*p && !bad) {
          if (*p == '"') { closed = 1; p++; break; }
          if (*p == '\\') {
            char c = p[1];
            if (!c || c == '\n') { bad = 1; break; }
            if (c == '$' || c == '`' || c == '"' || c == '\\') {
              _sh_fa(&w, &wcap, &wl, &c, 1); p += 2;
            } else { _sh_fa(&w, &wcap, &wl, "\\", 1); p++; }
            continue;
          }
          if (*p == '`') { bad = 1; break; }
          if (*p == '$') {
            const char *q = p + 1, *ns;
            char nm[256];
            size_t nlen;
            int br = 0;
            if (*q == '{') { br = 1; q++; }
            if (!(*q == '_' || (*q >= 'A' && *q <= 'Z') || (*q >= 'a' && *q <= 'z'))) { bad = 1; break; }
            q++;
            while (*q == '_' || (*q >= '0' && *q <= '9') || (*q >= 'A' && *q <= 'Z') || (*q >= 'a' && *q <= 'z')) q++;
            if (br) { if (*q != '}') { bad = 1; break; } }
            ns = p + 1 + (br ? 1 : 0);
            nlen = (size_t)(q - ns);
            if (nlen == 0 || nlen >= sizeof nm) { bad = 1; break; }
            memcpy(nm, ns, nlen); nm[nlen] = 0;
            { const char *val = getenv(nm); if (val) _sh_fa(&w, &wcap, &wl, val, strlen(val)); }
            p = q + (br ? 1 : 0);
            seg = 1;
            continue;
          }
          _sh_fa(&w, &wcap, &wl, p, 1); p++;
        }
        if (bad) break;
        if (!closed) { bad = 1; break; }
        seg = 1;
      } else if (!*p || *p == ' ' || *p == '\t' || *p == '\n' || *p == '>' ||
                 *p == '<' || *p == '&' || *p == '|' || *p == ';' || *p == '`' ||
                 *p == '(' || *p == ')') {
        /* a newline ends the word here; the next loop turn then bails */
        break;
      } else if (*p == '\\') {
        if (!p[1] || p[1] == '\n') { bad = 1; break; }
        _sh_fa(&w, &wcap, &wl, p + 1, 1); p += 2; seg = 1;
      } else if (*p == '$' || *p == '*' || *p == '?' || *p == '[' || *p == '~' ||
                 *p == '!' || *p == '{' || *p == '}') {
        bad = 1; break;
      } else {
        _sh_fa(&w, &wcap, &wl, p, 1); p++; seg = 1;
      }
    }
    if (bad || !seg) { bad = 1; break; }
    if (tgt) {
      if (tl) { bad = 1; break; }
      _sh_fa(&t, &tcap, &tl, w, wl);
      tgt = 0;
    } else {
      if (nwords) _sh_fa(&a, &acap, &al, " ", 1);
      _sh_fa(&a, &acap, &al, w, wl);
      nwords++;
    }
  }
  if (!bad && tgt == 0 && nredir == 1 && tl > 0 && nwords >= 1 && a) {
    /* `xxd -r -p IN` — the reverse-plain decode, in process: the
     * frame-present path runs it once per frame (~200KB of hex), and
     * forking bash + xxd for that was 4.7% of a first-frame run.
     * Semantics copied from xxd: ' ' TAB LF CR skip without disturbing
     * a pending nibble, any other non-hex byte discards it, a trailing
     * odd nibble is dropped. A file that does not open (xxd would exit
     * 2 with its own message) falls through to system() untouched. */
    if (nwords == 4 && al >= 10 && memcmp(a, "xxd -r -p ", 10) == 0) {
      FILE *in = fopen(a + 10, "rb");
      if (in) {
        f = fopen(t, append ? "ab" : "wb");
        if (f) {
          /* 64 KiB out: an fwrite this size skips stdio's buffer and is
           * ONE write(2), so a 300 KB frame leaves in ~5 syscalls, not
           * 75. A watcher polling the destination then finds a whole
           * frame (or a clean truncation) instead of a stream of
           * quarter-written ones, and the kernel stops paying a syscall
           * per 4 KB of every hex-decoded file. */
          unsigned char hbuf[65536], obuf[65536];
          size_t hgot, hi_i, on = 0;
          int hlo = -1, hd;
          while ((hgot = fread(hbuf, 1, sizeof hbuf, in)) > 0) {
            for (hi_i = 0; hi_i < hgot; hi_i++) {
              /* ONE table lookup per byte instead of a class chain: the
               * input is random hex, so the chain mispredicted on nearly
               * every byte. Measured on a 320x240 frame's hex (691KB):
               * 7.2 ms -> 1.6 ms per decode. Values < 16 are nibbles, 0xFF
               * is separator whitespace, 0xFE is any other byte. */
              unsigned hv = _sh_hexv[hbuf[hi_i]];
              if (hv < 16u) hd = (int)hv;
              else if (hv == 0xFEu) { hlo = -1; continue; }
              else continue;
              if (hlo < 0) hlo = hd;
              else {
                /* batched: one fwrite per 4KB, not per byte — a 1-byte
                 * fwrite costs a stdio call per pixel otherwise */
                obuf[on++] = (unsigned char)((hlo << 4) | hd);
                hlo = -1;
                if (on == sizeof obuf) { fwrite(obuf, 1, on, f); on = 0; }
              }
            }
          }
          if (on) fwrite(obuf, 1, on, f);
          fclose(f);
          fclose(in);
          _sh_rc = 0;
          free(w); free(a); free(t);
          return 0;
        }
        fclose(in);
      }
    }
    /* `cat SRC > DEST` and `tail -n +2 SRC > DEST` — file-to-file copies,
     * and between them the standard way a script pops the first line off a
     * queue file (`x=$(head -n 1 F)`, then `tail -n +2 F > T; cat T > F`).
     * Both forked a coreutils process per call; MIMEcroft pays them once
     * per key consumed, which is why its input phase measured 13 ms/frame
     * (60% of the loop) while a key was held. Only a plain single-operand
     * copy is taken: the source must be a regular file, the output is
     * truncated first exactly as the shell's redirect truncates, and an
     * unreadable source falls back to system() so bash's stderr text and
     * exit status are unchanged. */
    {
      const char *src = 0;
      int skip_first = 0;
      struct stat cst;
      if (nwords == 2 && al > 4 && memcmp(a, "cat ", 4) == 0) {
        src = a + 4;
      } else if (nwords == 4 && al > 11 && memcmp(a, "tail -n +2 ", 11) == 0) {
        src = a + 11;
        skip_first = 1;
      }
      if (src && *src && stat(src, &cst) == 0 && S_ISREG(cst.st_mode)) {
        FILE *in;
        f = fopen(t, append ? "ab" : "wb");
        if (f) {
          in = fopen(src, "rb");
          if (in) {
            char cbuf[8192];
            size_t cgot;
            int cerr = 0;
            if (skip_first) {
              int hit = 0;
              while (!hit && (cgot = fread(cbuf, 1, sizeof cbuf, in)) > 0) {
                size_t ci = 0;
                while (ci < cgot && cbuf[ci] != '\n') ci++;
                if (ci < cgot) {
                  hit = 1;
                  fwrite(cbuf + ci + 1, 1, cgot - ci - 1, f);
                }
              }
              cerr = ferror(in);
            }
            while (!cerr && (cgot = fread(cbuf, 1, sizeof cbuf, in)) > 0) {
              fwrite(cbuf, 1, cgot, f);
            }
            cerr = cerr || ferror(in);
            fclose(in);
            fclose(f);
            _sh_rc = cerr ? 1 : 0;
            free(w); free(a); free(t);
            return 0;
          }
          fclose(f);
        }
      }
    }
    /* `printf FORMAT WORD > FILE` — printf with ONE argument and a format
     * that is literal text plus `%s` plus the simple escapes (`\n`, `\t`,
     * `\r`, `\\`) has fully determined bytes, so it is a file WRITE and
     * not a shell command. MIMEcroft truncates its key queue with
     * `printf %s` once per key read, which forked bash per frame.
     *
     * Refused (system() path, byte-identical to before): a format with an
     * embedded space (the word join above cannot re-split it), any other
     * conversion or a width/precision flag, the `\0nnn`/`\xHH`/`\u`
     * escapes this does not reproduce, more than one argument, and any
     * argument count the join could have flattened. Every refusal keeps
     * bash's bytes, which is what `printf` would have printed. */
    if (nwords == 3 && al > 7 && memcmp(a, "printf ", 7) == 0) {
      const char *fmt = a + 7;
      const char *sp = strchr(fmt, ' ');
      if (sp && sp > fmt) {
        const char *arg = sp + 1;
        int ok = 1, ns = 0;
        for (const char *q = fmt; q < sp && ok; q++) {
          if (*q == '%') {
            if (q + 1 < sp && q[1] == 's') { ns++; q++; } else ok = 0;
          } else if (*q == '\\') {
            char e = q[1];
            if (e == 'n' || e == 't' || e == 'r' || e == '\\') q++;
            else ok = 0;
          }
        }
        if (ok && ns == 1) {
          f = fopen(t, append ? "ab" : "wb");
          if (f) {
            for (const char *q = fmt; q < sp; q++) {
              if (*q == '%') { fwrite(arg, 1, strlen(arg), f); q++; }
              else if (*q == '\\') {
                q++;
                fputc(*q == 'n' ? '\n' : *q == 't' ? '\t'
                    : *q == 'r' ? '\r' : '\\', f);
              } else fputc(*q, f);
            }
            fclose(f);
            _sh_rc = 0;
            free(w); free(a); free(t);
            return 0;
          }
        }
      }
    }
    vl = 0;
    while (a[vl] && a[vl] != ' ') vl++;
    is_echo = (vl == 4 && memcmp(a, "echo", 4) == 0);
    is_colon = (vl == 1 && a[0] == ':');
    /* only a first argument that cannot be an option: bash's echo would
     * honour -n/-e/-E there, and we always want its one trailing newline */
    if (is_colon || (is_echo && (nwords == 1 || a[vl + 1] != '-'))) {
      f = fopen(t, append ? "a" : "w");
      if (f) {
        if (is_echo) {
          if (nwords > 1) fwrite(a + vl + 1, 1, al - vl - 1, f);
          fputc('\n', f);
        }
        fclose(f);
        _sh_rc = 0;
        free(w); free(a); free(t);
        return 0;
      }
    }
  }
  free(w); free(a); free(t);
  return -1;
}
static int _sh_system_rc(void) {
  if (_sh_echo_fast(_sh_cmd ? _sh_cmd : "") >= 0) return _sh_rc;
  _sh_wrap_cmd(_sh_cmd ? _sh_cmd : "");
  int rc = system(_sh_wrap);
  _sh_rc = (rc == -1) ? 127 : (WIFEXITED(rc) ? WEXITSTATUS(rc) : 1);
  return _sh_rc;
}
static inline void _sh_run(void) { (void)_sh_system_rc(); }
/* run the built command, capture stdout, strip trailing newlines */
static inline void _sh_capture(_sh_vbuf *d, const char *cmd) {
  char *dp = _sh_vgrow(d, 1); dp[0] = 0;
  if (!cmd || !*cmd) { _sh_rc = 0; return; }
  if (strncmp(cmd, "head -n 1 \"$", 12) == 0) {
    const char *nm = cmd + 12; size_t nl = 0; int ok = 1;
    while (nm[nl] && nm[nl] != '\"') { if (!isalnum((unsigned char)nm[nl]) && nm[nl] != '_') ok = 0; nl++; }
    if (ok && nl > 0 && nl < 64 && nm[nl] == '\"' && nm[nl + 1] == 0) {
      char vn[80]; memcpy(vn, nm, nl); vn[nl] = 0;
      const char *path = getenv(vn);
      if (path) {
        FILE *hf = fopen(path, "r");
        if (hf) {
          size_t n = 0; int c;
          while ((c = fgetc(hf)) != EOF && c != '\n') { _sh_vgrow(d, n + 2); d->p[n++] = (char)c; }
          d->p[n] = 0;
          fclose(hf);
          while (n > 0 && d->p[n - 1] == '\r') d->p[--n] = 0;
          _sh_rc = 0; return;
        }
      }
    }
  }
  _sh_wrap_cmd(cmd);
  FILE *p = popen(_sh_wrap, "r");
  if (!p) { _sh_rc = 127; return; }
  size_t n = 0, r;
  do {
    _sh_vgrow(d, n + 8192);
    r = fread(d->p + n, 1, d->cap - n - 1, p);
    n += r;
  } while (r > 0);
  d->p[n] = 0;
  int rc = pclose(p);
  _sh_rc = (rc == -1) ? 127 : (WIFEXITED(rc) ? WEXITSTATUS(rc) : 1);
  while (n > 0 && (d->p[n - 1] == '\n' || d->p[n - 1] == '\r')) d->p[--n] = 0;
}
static char *_sh_capture_fn(void (*fn)(void), _sh_vbuf *vb) {
  _sh_vgrow(vb, 1); vb->p[0] = 0;
  FILE *t = tmpfile();
  if (!t) return vb->p;
  fflush(stdout);
  int saved = dup(1);
  dup2(fileno(t), 1);
  fn();
  fflush(stdout);
  dup2(saved, 1); close(saved);
  rewind(t);
  size_t n = 0, r;
  do {
    _sh_vgrow(vb, n + 8192);
    r = fread(vb->p + n, 1, vb->cap - n - 1, t);
    n += r;
  } while (r > 0);
  vb->p[n] = 0;
  fclose(t);
  while (n > 0 && (vb->p[n - 1] == '\n' || vb->p[n - 1] == '\r')) vb->p[--n] = 0;
  return vb->p;
}
static char *_sh_ret_val(_sh_vbuf *vb, const char *v) {
  size_t n = v ? strlen(v) : 0;
  char *p = _sh_vgrow(vb, n + 1);
  if (v) memcpy(p, v, n);
  p[n] = 0;
  while (n > 0 && (p[n - 1] == '\n' || p[n - 1] == '\r')) p[--n] = 0;
  return p;
}
static char *_sh_call_fn(void (*fn)(void), char **av, int n, _sh_vbuf *vb) {
  char *scmd = _sh_cmd; size_t scap = _sh_cap; _sh_cmd = 0; _sh_cap = 0;
  (void)av; (void)n;
  _sh_capture_fn(fn, vb);
  _sh_cmd = scmd; _sh_cap = scap;
  return vb->p;
}
/* string-var ++/-- — function-call boundaries are sequence
   points, so two mutations in one expression stay ordered */
static long long _sh_postinc(char **v, int d) {
  long long r = atoll(*v ? *v : "");
  char b[32]; snprintf(b, sizeof b, "%lld", (long long)(r + d));
  free(*v); *v = _sh_xstrdup(b); return r;
}
static long long _sh_preinc(char **v, int d) {
  long long r = atoll(*v ? *v : "") + d;
  char b[32]; snprintf(b, sizeof b, "%lld", r);
  free(*v); *v = _sh_xstrdup(b); return r;
}
/* fixed-buffer forms: write in place (bound asserted elsewhere) */
static inline void _sh_import_env(const char *path) {
  FILE *p = fopen(path, "rb");
  if (!p) return;
  fseek(p, 0, SEEK_END); long sz = ftell(p); fseek(p, 0, SEEK_SET);
  if (sz <= 0) { fclose(p); return; }
  char *data = (char*)malloc((size_t)sz + 1);
  size_t rd = fread(data, 1, (size_t)sz, p); data[rd] = 0; fclose(p);
  char *q = data; char *end = data + rd;
  while (q < end) {
    size_t len = strnlen(q, (size_t)(end - q));
    char *eq = (char*)memchr(q, '=', len);
    if (eq && eq > q) {
      size_t nl = (size_t)(eq - q);
      int ok = isalpha((unsigned char)q[0]) || q[0] == '_';
      for (size_t k = 1; ok && k < nl; k++) ok = isalnum((unsigned char)q[k]) || q[k] == '_';
      if (ok) { char c = *eq; *eq = 0; setenv(q, eq + 1, 1); *eq = c; }
    }
    q += len + 1;
  }
  free(data);
}
/* eval / . : run the built command, then snapshot the child's
   post-command environment and import it so assignments persist */
static int _sh_state_run(void) {
  const char *suffix = " ; __shst_rc=$? ; env -0 > \"${_SH2ENVF}\" ; exit $__shst_rc";
  const char *pre = "set -a ; ";
  size_t l = _sh_cmd ? strlen(_sh_cmd) : 0, n = strlen(suffix), p0 = strlen(pre);
  _sh_grow(&_sh_cmd, &_sh_cap, l + n + p0 + 1);
  if (!_sh_cmd) return 127;
  memmove(_sh_cmd + p0, _sh_cmd, l + 1);
  memcpy(_sh_cmd, pre, p0);
  strcat(_sh_cmd, suffix);
  _sh_wrap_cmd(_sh_cmd);
  int rc = system(_sh_wrap);
  rc = (rc == -1) ? 127 : (WIFEXITED(rc) ? WEXITSTATUS(rc) : 1);
  const char *f = getenv("_SH2ENVF");
  if (f && *f) _sh_import_env(f);
  return rc;
}
/* field splitting (POSIX 2.5.6), IFS-DRIVEN — MEASURED 2026-11-04:
   a run of IFS WHITESPACE is ONE delimiter and is stripped at both
   ends; each IFS non-whitespace char delimits one field, so `a::b`
   has an empty middle field and `:a:` an empty first; an EMPTY IFS
   disables splitting. The pre-fix helper hard-coded space/tab/
   newline and never read IFS, so `IFS=:; for w in $v` gave 2 fields
   where bash gives 4 (`a::b: c` -> a, '', b, ' c').  */
static inline void _sh_export(const char *name, const char *val) {
  struct _sh_xe { char *n; char *blk; size_t cap; };
  static struct _sh_xe _xe[64];
  static int _xn;
  const char *v = val ? val : "";
  size_t ln = strlen(name), lv = strlen(v);
  int k = -1;
  for (int i = 0; i < _xn; i++) if (strcmp(_xe[i].n, name) == 0) { k = i; break; }
  if (k < 0) {
    if (_xn >= 64) { setenv(name, v, 1); return; }
    k = _xn++; _xe[k].n = _sh_xstrdup(name); _xe[k].blk = 0; _xe[k].cap = 0;
  }
  unsetenv(name);
  if (lv + ln + 2 > _xe[k].cap) {
    _xe[k].cap = lv + ln + 2;
    _xe[k].blk = (char*)realloc(_xe[k].blk, _xe[k].cap);
    if (!_xe[k].blk) { fprintf(stderr, "sh2c: out of memory\n"); exit(127); }
  }
  memcpy(_xe[k].blk, name, ln);
  _xe[k].blk[ln] = '=';
  memcpy(_xe[k].blk + ln + 1, v, lv + 1);
  putenv(_xe[k].blk);
}
static char *_sh_readline(void) {
  static _sh_vbuf _sh_rd = {0, 0};
  size_t n = 0;
  for (;;) {
    _sh_vgrow(&_sh_rd, n + 512);
    if (!fgets(_sh_rd.p + n, (int)(_sh_rd.cap - n), stdin)) break;
    n += strlen(_sh_rd.p + n);
    if (n > 0 && _sh_rd.p[n - 1] == '\n') break;
  }
  _sh_vgrow(&_sh_rd, n + 1); _sh_rd.p[n] = 0;
  while (n > 0 && (_sh_rd.p[n - 1] == '\n' || _sh_rd.p[n - 1] == '\r')) _sh_rd.p[--n] = 0;
  return _sh_rd.p;
}
static int _sh_fgets_line(FILE *f, _sh_vbuf *vb) {
  size_t n = 0;
  for (;;) {
    _sh_vgrow(vb, n + 512);
    if (!fgets(vb->p + n, (int)(vb->cap - n), f)) break;
    n += strlen(vb->p + n);
    if (n > 0 && vb->p[n - 1] == '\n') break;
  }
  _sh_vgrow(vb, n + 1); vb->p[n] = 0;
  return n > 0;
}
static int _sh_readline_from(const char *s, size_t *pos, _sh_vbuf *out) {
  if (!s) return 0;
  size_t n = strlen(s);
  if (*pos > n) return 0;
  if (*pos == n) {
    if (n == 0 || s[n - 1] == '\n') { _sh_vgrow(out, 1); out->p[0] = 0; *pos = n + 1; return 1; }
    return 0;
  }
  size_t i = *pos;
  while (i < n && s[i] != '\n') i++;
  size_t len = i - *pos;
  _sh_vgrow(out, len + 1);
  memcpy(out->p, s + *pos, len); out->p[len] = 0;
  *pos = (i < n) ? i + 1 : i;
  return 1;
}
/* ${x:off:len} substring (bash: off<0 counts from the end; len<0 counts
   from the STRING end and errors when it lands before the offset) */
/* ${arr[@]:off:len} — an ELEMENT slice of the space-joined string */
/* ${m[*]:off:len} / ${m[@]:off:len} — the ASSOC value slice: a ONE-BASED
   positive offset (0 and 1 both start at the first element, k>1 at
   k-1), out of range -> EMPTY, a negative offset clamped at 0, and a
   length that counts PRESENT elements (MEASURED 2026-11-05) */
static inline void _sh_assoc_rng(_sh_vbuf *d, char **a, size_t n, long long off, long long len, char sep) {
  if (off > (long long)n) { _sh_vgrow(d, 1); d->p[0] = 0; return; }
  long long b = off < 0 ? ((long long)n + off < 0 ? 0 : (long long)n + off)
                        : (off <= 1 ? 0 : off - 1);
  if (len < 0) { fprintf(stderr, "%lld: substring expression < 0\n", len); exit(1); }
  size_t dn = 0; int _f = 1; long long taken = 0;
  for (size_t i = (size_t)b; i < n; i++) {
    if (!a[i]) continue;
    if (taken >= len) break;
    if (_f) { _f = 0; } else if (sep) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
    for (const char *s = a[i]; *s; s++) { _sh_vgrow(d, dn + 2); d->p[dn++] = *s; }
    taken++;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static inline void _sh_arr_slice(_sh_vbuf *d, const char *s, long long off, long long len, char sep) {
  long long n = 0; const char *q;
  if (*s) { n = 1; for (q = s; *q; q++) if (*q == sep) n++; }
  long long b = off < 0 ? ((off < -(long long)n) ? -1 : (long long)n + off) : off;
  /* bash (MEASURED 2026-11-01): offset out of range -> EMPTY, never a
     clamped slice; array len<0 -> expansion error, no value */
  if (b < 0 || b >= (long long)n) { _sh_vgrow(d, 1); d->p[0] = 0; return; }
  if (len < 0) { fprintf(stderr, "%lld: substring expression < 0\n", len); exit(1); }
  long long e = len > (long long)n - b ? (long long)n : b + len; /* b<n: no signed overflow */
  size_t dn = 0; const char *p = s; long long i = 0;
  while (i < e) {
    const char *w = p;
    while (*p && *p != sep) p++;
    if (i >= b) {
      if (i > b) { _sh_vgrow(d, dn + 2); d->p[dn++] = sep; }
      size_t wl = (size_t)(p - w);
      _sh_vgrow(d, dn + wl + 1);
      memcpy(d->p + dn, w, wl); dn += wl;
    }
    i++;
    if (*p == sep) p++; else break;
  }
  _sh_vgrow(d, dn + 1); d->p[dn] = 0;
}
static char *_sh_substr(_sh_vbuf *d, const char *s, long long off, long long len) {
  size_t n = strlen(s);
  long long b = off < 0 ? ((off < -(long long)n) ? -1 : (long long)n + off) : off;
  /* bash (MEASURED 2026-11-01): offset out of range -> EMPTY; len<0
     counts from the STRING end (e = n+len, NOT b+n+len) and errors
     when the adjusted end falls before b */
  if (b < 0 || b > (long long)n) { _sh_vgrow(d, 1); d->p[0] = 0; return d->p; }
  long long e;
  if (len < 0) {
    if (len < -(long long)n) { fprintf(stderr, "%lld: substring expression < 0\n", len); exit(1); }
    e = (long long)n + len;
    if (e < b) { fprintf(stderr, "%lld: substring expression < 0\n", len); exit(1); }
  } else { e = len > (long long)n - b ? (long long)n : b + len; }
  if (e > (long long)n) e = (long long)n;
  size_t out = (size_t)(e - b);
  _sh_vgrow(d, out + 1);
  memcpy(d->p, s + b, out); d->p[out] = 0;
  return d->p;
}
/* ${s//pat/repl} - literal replace-all */
static char *_sh_replace(_sh_vbuf *d, const char *s, const char *pat, const char *repl) {
  size_t pn = strlen(pat), rn = strlen(repl), dn = 0;
  const char *p = s;
  _sh_vgrow(d, 1);
  if (!pn) { size_t n = strlen(s); _sh_vgrow(d, n + 1); memcpy(d->p, s, n + 1); return d->p; }
  while (*p) {
    const char *hit = strstr(p, pat);
    if (!hit) break;
    size_t pre = (size_t)(hit - p);
    _sh_vgrow(d, dn + pre + rn + 1);
    memcpy(d->p + dn, p, pre); dn += pre;
    memcpy(d->p + dn, repl, rn); dn += rn;
    p = hit + pn;
  }
  size_t rest = strlen(p);
  _sh_vgrow(d, dn + rest + 1);
  memcpy(d->p + dn, p, rest + 1);
  return d->p;
}
/* FIRST match only — bash ${var/pat/repl} */
static char *_sh_replace_first(_sh_vbuf *d, const char *s, const char *pat, const char *repl) {
  size_t pn = strlen(pat), rn = strlen(repl), dn = 0;
  const char *p = s;
  _sh_vgrow(d, 1);
  if (!pn) { size_t n = strlen(s); _sh_vgrow(d, n + 1); memcpy(d->p, s, n + 1); return d->p; }
  const char *hit = strstr(p, pat);
  if (!hit) { size_t n = strlen(s); _sh_vgrow(d, n + 1); memcpy(d->p, s, n + 1); return d->p; }
  size_t pre = (size_t)(hit - p);
  _sh_vgrow(d, pre + rn + strlen(hit + pn) + 1);
  memcpy(d->p, p, pre); dn = pre;
  memcpy(d->p + dn, repl, rn); dn += rn;
  p = hit + pn;
  strcpy(d->p + dn, p);
  return d->p;
}
/* $PIPESTATUS[i] — comma-joined stage statuses imported from the pipeline child */
static inline void _sh_mstr_set_from(char **slot, const char *val) {
  /* Heap ownership like the scalar COPY path: decls are
     NULL-init'd and every write here strdups, so freeing
     the old value is safe — and required, else every
     loop iteration leaks the previous line. Always
     strdup (never store a "" literal) so the slot never
     aliases static storage a later free would fault on. */
  free(*slot);
  *slot = _sh_xstrdup(val ? val : "");
}
/* ${s#pat}/${s##pat} prefix strip (glob-aware, greedy = longest) */
static char *_sh_strippre(_sh_vbuf *d, const char *s, const char *pat, int greedy) {
  static _sh_vbuf sc = {0, 0};
  size_t n = strlen(s);
  _sh_vgrow(&sc, n + 1); strcpy(sc.p, s);
  size_t best = 0;
  for (size_t i = 0; i <= n; i++) {
    char c = sc.p[i]; sc.p[i] = 0;
    if (fnmatch(pat, sc.p, 0) == 0) best = i;
    sc.p[i] = c;
    if (!greedy && best) break;
  }
  _sh_vgrow(d, n - best + 1);
  strncpy(d->p, sc.p + best, n - best); d->p[n - best] = 0;
  return d->p;
}
/* ${s%pat}/${s%%pat} suffix strip (the pattern matches a SUFFIX) */
static char *_sh_stripsuf(_sh_vbuf *d, const char *s, const char *pat, int greedy) {
  static _sh_vbuf sc = {0, 0};
  size_t n = strlen(s);
  _sh_vgrow(&sc, n + 1); strcpy(sc.p, s);
  size_t best = n;
  if (greedy) {
    for (size_t i = n; i > 0; i--) {
      if (fnmatch(pat, sc.p + (n - i), 0) == 0) { best = n - i; break; }
    }
  } else {
    for (size_t i = 1; i <= n; i++) {
      if (fnmatch(pat, sc.p + (n - i), 0) == 0) { best = n - i; break; }
    }
  }
  _sh_vgrow(d, best + 1);
  strncpy(d->p, sc.p, best); d->p[best] = 0;
  return d->p;
}

/* native pipeline: argv stages (exec'd) + builtin thunks (forked) */
typedef struct { char **argv; void (*fn)(void); } _sh_stage;
static char *_sh_pipeline(_sh_stage *st, int n, _sh_vbuf *vb) {
  int outfd[2]; pid_t pids[64]; int np = 0; int prev = -1;
  _sh_vgrow(vb, 1); vb->p[0] = 0;
  if (pipe(outfd) != 0) { _sh_rc = 127; return vb->p; }
  for (int i = 0; i < n; i++) {
    int pfd[2]; int last = (i == n - 1);
    if (!last && pipe(pfd) != 0) break;
    fflush(stdout); fflush(stderr);
    pid_t pid = fork();
    if (pid < 0) break;
    if (pid == 0) {
      if (last) { dup2(outfd[1], 1); }
      close(outfd[0]); close(outfd[1]);
      if (!last) { close(pfd[0]); dup2(pfd[1], 1); close(pfd[1]); }
      if (prev >= 0) { dup2(prev, 0); close(prev); }
      if (st[i].fn) { st[i].fn(); fflush(stdout); _exit(0); }
      execvp(st[i].argv[0], st[i].argv);
      _exit(127);
    }
    if (np < 64) pids[np++] = pid;
    if (prev >= 0) close(prev);
    if (!last) { close(pfd[1]); prev = pfd[0]; }
  }
  close(outfd[1]);
  if (prev >= 0) close(prev);
  size_t gn = 0;
  for (;;) {
    _sh_vgrow(vb, gn + 8192);
    ssize_t r2 = read(outfd[0], vb->p + gn, vb->cap - gn - 1);
    if (r2 < 0) { if (errno == EINTR) continue; break; }
    if (r2 == 0) break;
    gn += (size_t)r2;
  }
  vb->p[gn] = 0; close(outfd[0]);
  int status = 0;
  for (int i = 0; i < np; i++) waitpid(pids[i], &status, 0);
  _sh_rc = (np == 0) ? 127 : (WIFEXITED(status) ? WEXITSTATUS(status) : 1);
  while (gn > 0 && (vb->p[gn - 1] == '\n' || vb->p[gn - 1] == '\r')) vb->p[--gn] = 0;
  return vb->p;
}

static inline void _sh_pipeline_out(_sh_stage *st, int n) {
  pid_t pids[64]; int np = 0; int prev = -1;
  for (int i = 0; i < n; i++) {
    int pfd[2]; int last = (i == n - 1);
    if (!last && pipe(pfd) != 0) break;
    fflush(stdout); fflush(stderr);
    pid_t pid = fork();
    if (pid < 0) break;
    if (pid == 0) {
      if (!last) { close(pfd[0]); dup2(pfd[1], 1); close(pfd[1]); }
      if (prev >= 0) { dup2(prev, 0); close(prev); }
      if (st[i].fn) { st[i].fn(); fflush(stdout); _exit(_sh_rc); }
      execvp(st[i].argv[0], st[i].argv);
      _exit(127);
    }
    if (np < 64) pids[np++] = pid;
    if (prev >= 0) close(prev);
    if (!last) { close(pfd[1]); prev = pfd[0]; }
  }
  if (prev >= 0) close(prev);
  int status = 0;
  for (int i = 0; i < np; i++) waitpid(pids[i], &status, 0);
  _sh_rc = (np == 0) ? 127 : (WIFEXITED(status) ? WEXITSTATUS(status) : 1);
}

/* [ -f/-d/-e/-s/... ] file tests (only used ops) */
/* mkdir -p: create parents as needed (EEXIST is success) */
static int _sh_mkdir_p_at(char *p) {
  if (mkdir(p, 0777) == 0) return 0;
  if (errno == EEXIST) { struct stat st; return (stat(p, &st) == 0 && S_ISDIR(st.st_mode)) ? 0 : 1; }
  for (char *q = p + 1; *q; q++) {
    if (*q != '/') continue;
    *q = 0;
    if (mkdir(p, 0777) != 0 && errno != EEXIST) { *q = '/'; return 1; }
    *q = '/';
  }
  if (mkdir(p, 0777) == 0 || errno == EEXIST) return 0;
  return 1;
}
static int _sh_mkdir_p(const char *p0) {
  char *p = _sh_xstrdup(p0);
  int r = _sh_mkdir_p_at(p);
  free(p);
  return r;
}
char* longline = NULL;

static char *_cap_0(void);
static char *_cap_1(void);
static char *_cap_3(void);
static char *_cap_5(void);
static char *_cap_7(void);
static char *_cap_10(void);
static char *_cap_11(void);
static char *_cap_13(void);
static char *_cap_15(void);
static char *_cap_18(void);
static int _sh_site_2(void);
static int _sh_site_4(void);
static int _sh_site_6(void);
static int _sh_site_8(void);
static int _sh_site_9(void);
static int _sh_site_12(void);
static int _sh_site_14(void);
static int _sh_site_16(void);
static int _sh_site_17(void);
static inline void _stg0_0(void);
static inline void _stg5_0(void);
static inline void _stg6_0(void);
static inline void _stg7_0(void);
static inline void _stg15_0(void);
static inline void _stg16_0(void);

static inline void _stg0_0(void) {
  fputs("text with pattern\n", stdout), _sh_rc = 0, 1;
}

static inline void _stg5_0(void) {
  fputs("line1\nline2\nTARGET\nline4\nline5\n", stdout), _sh_rc = 0;
}

static inline void _stg6_0(void) {
  fputs("line1\nline2\nTARGET\nline4\nline5\n", stdout), _sh_rc = 0;
}

static inline void _stg7_0(void) {
  fputs("line1\nline2\nTARGET\nline4\nline5\n", stdout), _sh_rc = 0;
}

static inline void _stg15_0(void) {
  printf("%s\n", longline), _sh_rc = 0, 1;
}

static inline void _stg16_0(void) {
  fputs("foo\nfoobar\nbar\n", stdout), _sh_rc = 0;
}

static char *_cap_0(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c0_cmd = 0; static size_t _c0_cap = 0;
  static char *_c0_wb = 0; static size_t _c0_wcap = 0;
_sh_bres(&_c0_cmd, &_c0_cap);
_sh_bword(&_c0_cmd, &_c0_cap, "echo");
_sh_bword(&_c0_cmd, &_c0_cap, "line1\nline2\nline3");
_sh_badd(&_c0_cmd, &_c0_cap, " |");
_sh_bword(&_c0_cmd, &_c0_cap, "grep");
_sh_bword(&_c0_cmd, &_c0_cap, "-v");
_sh_bword(&_c0_cmd, &_c0_cap, "line2");
_sh_badd(&_c0_cmd, &_c0_cap, " |");
_sh_bword(&_c0_cmd, &_c0_cap, "wc");
_sh_bword(&_c0_cmd, &_c0_cap, "-l");
_sh_capture(&buf, _c0_cmd);
return buf.p;
}

static char *_cap_1(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c1_cmd = 0; static size_t _c1_cap = 0;
  static char *_c1_wb = 0; static size_t _c1_wcap = 0;
_sh_bres(&_c1_cmd, &_c1_cap);
_sh_bword(&_c1_cmd, &_c1_cap, "echo");
_sh_bword(&_c1_cmd, &_c1_cap, "match\nno match\nmatch again");
_sh_badd(&_c1_cmd, &_c1_cap, " |");
_sh_bword(&_c1_cmd, &_c1_cap, "grep");
_sh_bword(&_c1_cmd, &_c1_cap, "-c");
_sh_bword(&_c1_cmd, &_c1_cap, "match");
_sh_capture(&buf, _c1_cmd);
return buf.p;
}

static char *_cap_3(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c3_cmd = 0; static size_t _c3_cap = 0;
  static char *_c3_wb = 0; static size_t _c3_wcap = 0;
_sh_bres(&_c3_cmd, &_c3_cap);
_sh_bword(&_c3_cmd, &_c3_cap, "wc");
_sh_bword(&_c3_cmd, &_c3_cap, "-l");
_sh_badd(&_c3_cmd, &_c3_cap, " 0<");
_sh_bword(&_c3_cmd, &_c3_cap, "/tmp/grep_out.txt");
_sh_capture(&buf, _c3_cmd);
return buf.p;
}

static char *_cap_5(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c5_cmd = 0; static size_t _c5_cap = 0;
  static char *_c5_wb = 0; static size_t _c5_wcap = 0;
_sh_bres(&_c5_cmd, &_c5_cap);
_sh_bword(&_c5_cmd, &_c5_cap, "wc");
_sh_bword(&_c5_cmd, &_c5_cap, "-l");
_sh_badd(&_c5_cmd, &_c5_cap, " 0<");
_sh_bword(&_c5_cmd, &_c5_cap, "/tmp/grep_out.txt");
_sh_capture(&buf, _c5_cmd);
return buf.p;
}

static char *_cap_7(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c7_cmd = 0; static size_t _c7_cap = 0;
  static char *_c7_wb = 0; static size_t _c7_wcap = 0;
_sh_bres(&_c7_cmd, &_c7_cap);
_sh_bword(&_c7_cmd, &_c7_cap, "wc");
_sh_bword(&_c7_cmd, &_c7_cap, "-l");
_sh_badd(&_c7_cmd, &_c7_cap, " 0<");
_sh_bword(&_c7_cmd, &_c7_cap, "/tmp/grep_out.txt");
_sh_capture(&buf, _c7_cmd);
return buf.p;
}

static char *_cap_10(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c10_cmd = 0; static size_t _c10_cap = 0;
  static char *_c10_wb = 0; static size_t _c10_wcap = 0;
_sh_bres(&_c10_cmd, &_c10_cap);
_sh_badd(&_c10_cmd, &_c10_cap, " grep");
_sh_badd(&_c10_cmd, &_c10_cap, " -o");
_sh_bword(&_c10_cmd, &_c10_cap, "pattern");
_sh_badd(&_c10_cmd, &_c10_cap, " <<<");
_sh_bword(&_c10_cmd, &_c10_cap, "text with pattern in it");
_sh_capture(&buf, _c10_cmd);
return buf.p;
}

static char *_cap_11(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c11_cmd = 0; static size_t _c11_cap = 0;
  static char *_c11_wb = 0; static size_t _c11_wcap = 0;
_sh_bres(&_c11_cmd, &_c11_cap);
_sh_bword(&_c11_cmd, &_c11_cap, "echo");
_sh_bword(&_c11_cmd, &_c11_cap, "text with pattern in it");
_sh_badd(&_c11_cmd, &_c11_cap, " |");
_sh_bword(&_c11_cmd, &_c11_cap, "grep");
_sh_bword(&_c11_cmd, &_c11_cap, "-n");
_sh_bword(&_c11_cmd, &_c11_cap, "pattern");
_sh_badd(&_c11_cmd, &_c11_cap, " |");
_sh_bword(&_c11_cmd, &_c11_cap, "cut");
_sh_bword(&_c11_cmd, &_c11_cap, "-d");
_sh_bword(&_c11_cmd, &_c11_cap, ":");
_sh_bword(&_c11_cmd, &_c11_cap, "-f");
_sh_bword(&_c11_cmd, &_c11_cap, "1");
_sh_capture(&buf, _c11_cmd);
return buf.p;
}

static char *_cap_13(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c13_cmd = 0; static size_t _c13_cap = 0;
  static char *_c13_wb = 0; static size_t _c13_wcap = 0;
_sh_bres(&_c13_cmd, &_c13_cap);
_sh_bword(&_c13_cmd, &_c13_cap, "grep");
_sh_bword(&_c13_cmd, &_c13_cap, "-r");
_sh_bword(&_c13_cmd, &_c13_cap, "subfile");
_sh_bword(&_c13_cmd, &_c13_cap, "/tmp/grep_sub");
_sh_badd(&_c13_cmd, &_c13_cap, " 2>");
_sh_bword(&_c13_cmd, &_c13_cap, "/dev/null");
_sh_badd(&_c13_cmd, &_c13_cap, " |");
_sh_bword(&_c13_cmd, &_c13_cap, "wc");
_sh_bword(&_c13_cmd, &_c13_cap, "-l");
_sh_capture(&buf, _c13_cmd);
return buf.p;
}

static char *_cap_15(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c15_cmd = 0; static size_t _c15_cap = 0;
  static char *_c15_wb = 0; static size_t _c15_wcap = 0;
_sh_bres(&_c15_cmd, &_c15_cap);
_sh_badd(&_c15_cmd, &_c15_cap, " printf");
_sh_badd(&_c15_cmd, &_c15_cap, " '%s'");
_sh_bword(&_c15_cmd, &_c15_cap, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
_sh_capture(&buf, _c15_cmd);
return buf.p;
}

static char *_cap_18(void) {
  static _sh_vbuf buf = {0, 0};
  static char *_c18_cmd = 0; static size_t _c18_cap = 0;
  static char *_c18_wb = 0; static size_t _c18_wcap = 0;
_sh_bres(&_c18_cmd, &_c18_cap);
_sh_bword(&_c18_cmd, &_c18_cap, "wc");
_sh_bword(&_c18_cmd, &_c18_cap, "-l");
_sh_badd(&_c18_cmd, &_c18_cap, " 0<");
_sh_bword(&_c18_cmd, &_c18_cap, "/tmp/grep_out.txt");
_sh_capture(&buf, _c18_cmd);
return buf.p;
}

static int _sh_site_2(void) {
_sh_reset();
_sh_word("echo");
_sh_word("line1\nline2\nTARGET\nline4\nline5");
_sh_addraw("|");
_sh_word("grep");
_sh_word("-A");
_sh_word("2");
_sh_word("TARGET");
_sh_addraw(">");
_sh_word("/tmp/grep_out.txt");
  return !_sh_system_rc();
}

static int _sh_site_4(void) {
_sh_reset();
_sh_word("echo");
_sh_word("line1\nline2\nTARGET\nline4\nline5");
_sh_addraw("|");
_sh_word("grep");
_sh_word("-B");
_sh_word("2");
_sh_word("TARGET");
_sh_addraw(">");
_sh_word("/tmp/grep_out.txt");
  return !_sh_system_rc();
}

static int _sh_site_6(void) {
_sh_reset();
_sh_word("echo");
_sh_word("line1\nline2\nTARGET\nline4\nline5");
_sh_addraw("|");
_sh_word("grep");
_sh_word("-C");
_sh_word("1");
_sh_word("TARGET");
_sh_addraw(">");
_sh_word("/tmp/grep_out.txt");
  return !_sh_system_rc();
}

static int _sh_site_8(void) {
_sh_reset();
_sh_word("grep");
_sh_word("-l");
_sh_word("content");
_sh_word("/tmp/grep_file.txt");
  return !_sh_system_rc();
}

static int _sh_site_9(void) {
_sh_reset();
_sh_word("grep");
_sh_word("-L");
_sh_word("nonexistent");
_sh_word("/tmp/grep_file.txt");
  return !_sh_system_rc();
}

static int _sh_site_12(void) {
_sh_reset();
_sh_word("echo");
_sh_word("subfile content");
_sh_addraw(">");
_sh_word("/tmp/grep_sub/file.txt");
  return !_sh_system_rc();
}

static int _sh_site_14(void) {
_sh_reset();
_sh_word("rm");
_sh_word("-r");
_sh_word("-f");
_sh_word("/tmp/grep_sub");
  return !_sh_system_rc();
}

static int _sh_site_16(void) {
_sh_reset();
_sh_word("echo");
_sh_export("longline", (longline ? longline : ""));
_sh_addraw("\"$longline\"");
_sh_addraw("|");
_sh_word("grep");
_sh_word("-m");
_sh_word("1");
_sh_word("a");
_sh_addraw(">");
_sh_word("/dev/null");
  return !_sh_system_rc();
}

static int _sh_site_17(void) {
_sh_reset();
_sh_word("echo");
_sh_word("foo\nfoobar\nbar");
_sh_addraw("|");
_sh_word("grep");
_sh_word("-w");
_sh_word("foo");
_sh_addraw(">");
_sh_word("/tmp/grep_out.txt");
  return !_sh_system_rc();
}

int main(void) {
  freopen("/dev/null", "w", stderr);
  setvbuf(stdout, 0, _IONBF, 0);
    char* count = NULL;
    char* found = NULL;
    char* lineno = NULL;
    char* matched = NULL;
    printf("%s\n", (char*)("== Basic grep parameters =="));
    _sh_rc = 0;
    char *_a0_1[] = {"grep", "-i", "PATTERN", 0};
    _sh_stage _sp0[] = {{0, _stg0_0}, {_a0_1, 0}};
    (((_sh_pipeline_out(_sp0, 2), _sh_rc == 0) && (fputs("  -i match: OK\n", stdout), _sh_rc = 0, 1)) || (fputs("  -i match: FAIL\n", stdout), _sh_rc = 0, 1));
    _sh_sset(&count, (char*)(_cap_0()));
    static _sh_vbuf _v1 = {0, 0};
    { const char *_a2_0 = ((count ? count : "")); size_t _l2_0 = strlen(_a2_0); _sh_vgrow(&_v1, 12 + _l2_0 + 13 + 1); char *_w2 = _v1.p; memcpy(_w2, "  -v count: ", 12); _w2 += 12; memcpy(_w2, _a2_0, _l2_0); _w2 += _l2_0; memcpy(_w2, " (expected 2)", 13); _w2 += 13; _w2[0] = 0; }
    printf("%s\n", (char*)(_v1.p));
    _sh_rc = 0;
    _sh_sset(&matched, (char*)(_cap_1()));
    static _sh_vbuf _v3 = {0, 0};
    { const char *_a4_0 = ((matched ? matched : "")); size_t _l4_0 = strlen(_a4_0); _sh_vgrow(&_v3, 12 + _l4_0 + 13 + 1); char *_w4 = _v3.p; memcpy(_w4, "  -c count: ", 12); _w4 += 12; memcpy(_w4, _a4_0, _l4_0); _w4 += _l4_0; memcpy(_w4, " (expected 2)", 13); _w4 += 13; _w4[0] = 0; }
    printf("%s\n", (char*)(_v3.p));
    _sh_rc = 0;
    printf("%s\n", (char*)("== Context parameters =="));
    _sh_rc = 0;
    _sh_site_2();
    printf("  -A 2 lines: %s (expected 3)\n", _cap_3()), _sh_rc = 0;
    _sh_site_4();
    printf("  -B 2 lines: %s (expected 3)\n", _cap_5()), _sh_rc = 0;
    _sh_site_6();
    printf("  -C 1 lines: %s (expected 3)\n", _cap_7()), _sh_rc = 0;
    printf("%s\n", (char*)("== File handling parameters =="));
    _sh_rc = 0;
    { FILE *_f = fopen("/tmp/grep_file.txt", "w"); if (_f) { fputs("content\n", _f); fclose(_f); } }
    char *_sh_uu_av8[] = {"grep", "-c", "content", "/tmp/grep_file.txt", 0};
    (((_sh_rc = _sh_uu_run((int)(sizeof _sh_uu_av8 / sizeof _sh_uu_av8[0]) - 1, _sh_uu_av8), _sh_rc == 0) && (fputs("  -c file: OK\n", stdout), _sh_rc = 0, 1)) || (fputs("  -c file: FAIL\n", stdout), _sh_rc = 0, 1));
    ((_sh_site_8() && (fputs("  -l: found\n", stdout), _sh_rc = 0, 1)) || (fputs("  -l: not found\n", stdout), _sh_rc = 0, 1));
    ((_sh_site_9() && (fputs("  -L: not found (correct)\n", stdout), _sh_rc = 0, 1)) || (fputs("  -L: found (wrong)\n", stdout), _sh_rc = 0, 1));
    printf("%s\n", (char*)("== Output formatting parameters =="));
    _sh_rc = 0;
    _sh_sset(&matched, (char*)(_cap_10()));
    static _sh_vbuf _v9 = {0, 0};
    { const char *_a10_0 = ((matched ? matched : "")); size_t _l10_0 = strlen(_a10_0); _sh_vgrow(&_v9, 13 + _l10_0 + 22 + 1); char *_w10 = _v9.p; memcpy(_w10, "  -o match: '", 13); _w10 += 13; memcpy(_w10, _a10_0, _l10_0); _w10 += _l10_0; memcpy(_w10, "' (expected 'pattern')", 22); _w10 += 22; _w10[0] = 0; }
    printf("%s\n", (char*)(_v9.p));
    _sh_rc = 0;
    _sh_sset(&lineno, (char*)(_cap_11()));
    static _sh_vbuf _v11 = {0, 0};
    { const char *_a12_0 = ((lineno ? lineno : "")); size_t _l12_0 = strlen(_a12_0); _sh_vgrow(&_v11, 11 + _l12_0 + 13 + 1); char *_w12 = _v11.p; memcpy(_w12, "  -n line: ", 11); _w12 += 11; memcpy(_w12, _a12_0, _l12_0); _w12 += _l12_0; memcpy(_w12, " (expected 1)", 13); _w12 += 13; _w12[0] = 0; }
    printf("%s\n", (char*)(_v11.p));
    _sh_rc = 0;
    printf("%s\n", (char*)("== Recursive parameters =="));
    _sh_rc = 0;
    { if ((({ int _mr = 0; { _mr |= _sh_mkdir_p("/tmp/grep_sub"); } _sh_rc = (_mr == 0 ? 0 : 1); _mr == 0; }))) { _sh_rc = 0;
        _sh_site_12();
      } else { _sh_rc = 1; }
    }
    _sh_sset(&found, (char*)(_cap_13()));
    static _sh_vbuf _v13 = {0, 0};
    { const char *_a14_0 = ((found ? found : "")); size_t _l14_0 = strlen(_a14_0); _sh_vgrow(&_v13, 16 + _l14_0 + 27 + 1); char *_w14 = _v13.p; memcpy(_w14, "  -r recursive: ", 16); _w14 += 16; memcpy(_w14, _a14_0, _l14_0); _w14 += _l14_0; memcpy(_w14, " files matched (expected 1)", 27); _w14 += 27; _w14[0] = 0; }
    printf("%s\n", (char*)(_v13.p));
    _sh_rc = 0;
    _sh_site_14();
    printf("%s\n", (char*)("== Line length parameters =="));
    _sh_rc = 0;
    _sh_sset(&longline, (char*)(_cap_15()));
    ((_sh_site_16() && (fputs("  -m 1 (long line): OK\n", stdout), _sh_rc = 0, 1)) || (fputs("  -m 1 (long line): FAIL\n", stdout), _sh_rc = 0, 1));
    printf("%s\n", (char*)("== Word-regexp and line-regexp parameters =="));
    _sh_rc = 0;
    _sh_site_17();
    printf("  -w word match lines: %s (expected 1)\n", _cap_18()), _sh_rc = 0;
    ({ unlink("/tmp/grep_file.txt"); unlink("/tmp/grep_out.txt"); _sh_rc = 0; (_sh_rc == 0); });
    free(count);
    free(found);
    free(lineno);
    free(matched);
    return _sh_rc;
}