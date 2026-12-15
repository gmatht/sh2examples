#include <stdio.h>
#include <sys/stat.h>
#include <sys/stat.h>
#include <time.h>

char IFS[256] = " \t\n"; /* bash's startup IFS */
/* [ -f/-d/-e/-s/... ] file tests (only used ops) */
static int _sh_is_N(const char *p) { struct stat st; return stat(p, &st) == 0 && st.st_mtime > time(0); }

int main(void) {
    ((_sh_is_N("/tmp/walrus_f") && (fputs("modified\n", stdout), 1)) || (fputs("not_modified\n", stdout), 1));
    return 0;
}