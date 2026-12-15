#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
use English qw(-no_match_vars $ERRNO $EVAL_ERROR $INPUT_RECORD_SEPARATOR $OS_ERROR $PROGRAM_NAME);

our $CHILD_ERROR = 0;
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $__ps_tmp3;
my $__ps_tmp4;
my $__ps_tmp5;
my $__ps_tmp6;
my @lines;

# __SH_RUN_EXT_BEGIN (UU-FFI.md external-command seam)
# uu-ffi .so present: in-process coreutils via uu_run (capture = temp-file
# fd-1 redirect around the in-process call — no pipe, so no concurrent-
# drain deadlock, and no C-side wrapper .so needed). Absent: guarded
# fork/exec fallback (one-time warning). The bash -c below is
# feature-guarded — check_qx strips this block before scanning.
my $__SH_UU = 0;
my $__SH_UU_FFI;
our $__sh_uu_rc = 0;
my %__SH_UU_OK = map { $_ => 1 } qw(cat wc ls sort sed awk grep date sha256sum uname basename dirname cp);
BEGIN {
    my @cand;
    push @cand, $ENV{SH2_UU_LIB} if defined $ENV{SH2_UU_LIB};
    for my $up ('', '../', '../../', '../../../', '../../../../', '../../../../../') {
        push @cand, "${up}runtime/lib/libcoreutils_ffi.so";
    }
    push @cand, 'libcoreutils_ffi.so';
    for my $lib (@cand) {
        next unless defined $lib && -e $lib;
        my $ok = eval {
            require FFI::Platypus;
            my $ffi = FFI::Platypus->new(lib => [$lib]);
            $ffi->attach([uu_run => '__sh_uu_run_ffi'] => ['string', 'int', 'string[]'] => 'int');
            $__SH_UU_FFI = $ffi;
            $__SH_UU = 1;
            1;
        };
        last if $ok;
    }
    unless ($__SH_UU) {
        # bash prints nothing here: the fallback must be SILENT (a notice on
        # stderr is itself a divergence). Opt in with SH2_UU_WARN=1.
        warn "sh2perl: uu-ffi .so (libcoreutils_ffi) not found — external commands fall back to fork/exec (slower)\n"
            if $ENV{SH2_UU_WARN};
    }
}
my $__SH_UU_SEQ = 0;
sub __sh_uu_run {
    my @argv = @_;
    if ($__SH_UU && ($__SH_UU_OK{ $argv[0] // '' } // 0)) {
        $__sh_uu_rc = __sh_uu_run_ffi($argv[0], scalar(@argv), \@argv);
        return;
    }
    system(@argv);
    $__sh_uu_rc = $? >> 8;
}
# ── pipeline front end (coreutils-ffi-pipeline C ABI) ──────────────
# uu_pipeline_run_str runs a LINEAR pipeline (a|b|c) with redirections
# in-process, so the Perl backend never emits `bash -c` for those shapes.
my $__SH_PIPE = 0;
my $__SH_PIPE_TRIED = 0;
# Shell single-quote a runtime value so the pipeline parser sees one argv.
sub __sh_q {
    my $s = shift;
    $s = '' unless defined $s;
    $s =~ s/'/'\\''/g;
    return "'$s'";
}
sub __sh_pipe_load {
    return 1 if $__SH_PIPE;
    return 0 if $__SH_PIPE_TRIED;
    $__SH_PIPE_TRIED = 1;
    my @cand;
    push @cand, $ENV{SH2_UU_PIPELINE_LIB} if defined $ENV{SH2_UU_PIPELINE_LIB};
    for my $up ('', '../', '../../', '../../../', '../../../../', '../../../../../') {
        push @cand, "${up}runtime/lib/libcoreutils_ffi_pipeline.so";
    }
    push @cand, 'libcoreutils_ffi_pipeline.so';
    for my $lib (@cand) {
        next unless defined $lib && -e $lib;
        my $ok = eval {
            require FFI::Platypus;
            my $ffi = FFI::Platypus->new(api => 2);
            $ffi->lib($lib);
            $ffi->attach([uu_pipeline_run_str => '__sh_pipe_run_str'] => ['string','string'] => 'int');
            $ffi->attach([uu_pipeline_last_code => '__sh_pipe_last_code'] => [] => 'int');
            $__SH_PIPE = 1;
            1;
        };
        last if $ok;
    }
    # Point the process backends at the multicall helper shipped alongside.
    if ($__SH_PIPE && !defined $ENV{UU_FFI_MULTICALL}) {
        for my $up ('', '../', '../../', '../../../') {
            my $m = "${up}runtime/lib/coreutils-ffi-multicall";
            if (-x $m) { $ENV{UU_FFI_MULTICALL} = $m; last; }
        }
    }
    $__SH_PIPE;
}
sub __sh_pipe_unsupported_util {
    my ($cmd) = @_;
    # The reconstructed command quotes each stage's util name. These are not
    # in the pipeline .so (non-uutils tools / shell builtins); routing them
    # in-process is a race between rc 127 (unknown util) and rc 141 (SIGPIPE
    # from the neighbour writing into the dead stage) — 141 is a real exit
    # code, so the caller skipped the shell fallback and printed nothing
    # (parse-sq-with-for, intermittently). Send them to the shell up front.
    return $cmd =~ m{(?:^|\|)\s*'(?:perl|python3?|bc|find|strings|gunzip|gzip|zstd|bzip2|xz|tar|unzip|mapfile|readarray|ruby|node|php)'};
}
sub __sh_pipe_run {
    my ($cmd, $opts) = @_;
    # `$$` in rebuilt shell text is the SCRIPT's pid in bash (one shell for
    # the whole program). Each rebuilt command here runs in a FRESH `bash -c`,
    # whose own `$$` would differ per call — so a source `2>/tmp/e.$$` writer
    # and a later `cat /tmp/e.$$` reader (single-quoted by __sh_q, never
    # expanded) could never agree (realpath-cmdsub's stderr capture). Expand
    # to the Perl pid up front so writer, reader and `unlink("…" . ($$))`
    # all name the same file.
    $cmd =~ s/\$\$/$$/g;
    if (__sh_pipe_load() && !__sh_pipe_unsupported_util($cmd)) {
        my $rc = __sh_pipe_run_str($cmd, defined $opts ? $opts : '');
        # `-2` parse / `-3` backend; `127` is the multicall's "unknown util"
        # (not a uutils command) — run those through the shell instead.
        if ($rc >= 0 && $rc != 127) { $CHILD_ERROR = $rc; return $rc; }
    }
    # Not parseable / unknown util / no backend / no .so: run it via the shell.
    # argv0 after the command STRING ($0, not `bash`): a rebuilt command may
    # contain `$0`/`${0}` from the source (`script_dir=$(cd -- "$(dirname
    # "$0")" && pwd)`), and bash passes the script's $0 down to every subshell
    # and pipeline. With argv0 defaulting to "bash", `dirname ${0}` saw "bash"
    # → "." → pwd returned the CWD instead of the script's directory
    # (qx-var-builtin-cd).
    system('bash', '-c', $cmd, $0);
    $CHILD_ERROR = $? >> 8;
    return $CHILD_ERROR;
}
# __SH_RUN_EXT_END

print "== Here-string with grep -o ==\n";
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
for my $__m (("some pattern here") =~ /pattern/g) { print $__m, "\n"; }
print "== Process substitution with comm ==\n";
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp0 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp0 or die "Cannot write file: $!\n";
print {$__fh} "a\nb\n";
close $__fh;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp1 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp1 or die "Cannot write file: $!\n";
print {$__fh} "b\nc\n";
close $__fh;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
do { my @__a = split(/\n/, do { local $INPUT_RECORD_SEPARATOR = undef; open(my $__f, '<', $__ps_tmp0) or die "comm: $__ps_tmp0: $ERRNO"; my $__c = <$__f>; close $__f; $__c }, -1); pop @__a if @__a && $__a[-1] eq q{}; my @__b = split(/\n/, do { local $INPUT_RECORD_SEPARATOR = undef; open(my $__g, '<', $__ps_tmp1) or die "comm: $__ps_tmp1: $ERRNO"; my $__c = <$__g>; close $__g; $__c }, -1); pop @__b if @__b && $__b[-1] eq q{}; my ($__i, $__j) = (0, 0); my @__out; while ($__i < @__a && $__j < @__b) { my $__c = $__a[$__i] cmp $__b[$__j]; if ($__c == 0) { push @__out, $__a[$__i]; $__i++; $__j++; } elsif ($__c < 0) { $__i++; } else { $__j++; } } if (@__out) { print STDOUT join("\n", @__out), "\n"; } }; $? = 0 << 8; $CHILD_ERROR = $? >> 8;do { unlink($__ps_tmp0, $__ps_tmp1); $? = 0 << 8; $CHILD_ERROR = $? >> 8; };
print "== readarray/mapfile ==\n";
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp2 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp2 or die "Cannot write file: $!\n";
print {$__fh} "x\ny\n";
close $__fh;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
@lines = do { open(my $__mf, '<', $__ps_tmp2) or die "mapfile: $ERRNO"; my @__l; my $__i = 0; while (my $__line = <$__mf>) { if ($__i < 0) { $__i++; next; } chomp $__line; push @__l, $__line; } close($__mf); @__l }; $? = 0 << 8; $CHILD_ERROR = $? >> 8;
do { unlink($__ps_tmp2); $? = 0 << 8; $CHILD_ERROR = $? >> 8; };
my $__sh2_pf_bad0 = 0;  # line 16
my $__sh2_pf_fl0;
my @__sh2_pa0 = (@lines);
my $__sh2_pa0_n = @__sh2_pa0 || 1;
my @__sh2_pa0_fl = (0);
my @__sh2_pa0_num = (0);
for (my $__sh2_pa0_v = 0; $__sh2_pa0_v < $__sh2_pa0_n; $__sh2_pa0_v++) {
    next unless $__sh2_pa0_num[$__sh2_pa0_v % 1];
    $__sh2_pf_fl0 = $__sh2_pa0_fl[$__sh2_pa0_v % 1];
    $__sh2_pa0[$__sh2_pa0_v] = ($__sh2_pf_fl0 ? (do {
    my ($__pf_s, $__pf_v, $__pf_bad, $__pf_msg) = ($__sh2_pa0[$__sh2_pa0_v], 0, 0, 'invalid number');
    my $__pf_t = $__pf_s;
    $__pf_t =~ s/\A[ \t\n]+//;
    if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<ip>[0-9a-fA-F]*)(?:\.(?<fp>[0-9a-fA-F]*))?(?:[pP](?<ex>[+-]?[0-9]+))?\z/s
        && (length($+{ip}) || (defined($+{fp}) && length($+{fp})))) {
        $__pf_v = hex($+{ip}) + ((defined($+{fp}) && length($+{fp})) ? hex($+{fp}) / 16 ** length($+{fp}) : 0);
        $__pf_v *= 2 ** $+{ex} if defined($+{ex}) && length($+{ex});
        $__pf_v = -$__pf_v if $+{sg} eq '-';
    } elsif ($__pf_t =~ /\A[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][+-]?[0-9]+)?\z/s) {
        $__pf_v = 0 + $__pf_t;
    } else {
        if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<dg>[0-9a-fA-F]*)/) {
            $__pf_v = hex($+{dg});
            $__pf_v = -$__pf_v if $+{sg} eq '-';
            $__pf_msg = 'invalid hex number';
        } elsif ($__pf_t =~ /\A(?<num>[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][+-]?[0-9]+)?)/) {
            $__pf_v = 0 + $+{num};
        }
        $__pf_bad = 1;
    }
    if ($__pf_bad) { print STDERR "printf: $__pf_s: $__pf_msg\n"; $__sh2_pf_bad0 = 1; }
    $__pf_v
}) : (do {
    my ($__pf_s, $__pf_v, $__pf_bad, $__pf_msg) = ($__sh2_pa0[$__sh2_pa0_v], 0, 0, 'invalid number');
    my $__pf_t = $__pf_s;
    $__pf_t =~ s/\A[ \t\n]+//;
    if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<dg>[0-9a-fA-F]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? hex($+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        if (length($+{rest}) || !length($+{dg})) { $__pf_bad = 1; $__pf_msg = 'invalid hex number'; }
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)0[bB](?<dg>[01]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? oct('0b' . $+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        $__pf_bad = 1 if length($+{rest}) || !length($+{dg});
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)0(?<dg>[0-7]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? oct('0' . $+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        if (length($+{rest})) { $__pf_bad = 1; $__pf_msg = 'invalid octal number'; }
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)(?<dg>[0-9]+)(?<rest>.*)\z/s) {
        $__pf_v = 0 + $+{dg};
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        $__pf_bad = 1 if length($+{rest});
    } else {
        $__pf_bad = 1;
    }
    if ($__pf_bad) { print STDERR "printf: $__pf_s: $__pf_msg\n"; $__sh2_pf_bad0 = 1; }
    $__pf_v
}));
}
for (my $__sh2_pa0_i = 0; $__sh2_pa0_i < $__sh2_pa0_n; $__sh2_pa0_i += 1) {
    my $__sh2_pa0_have = ($__sh2_pa0_i + 1 > $__sh2_pa0_n) ? $__sh2_pa0_n - $__sh2_pa0_i : 1;
    my @__sh2_pa0_pad = $__sh2_pa0_have >= 1 ? () : map { $__sh2_pa0_num[$_] ? 0 : '' } ($__sh2_pa0_have .. 1 - 1);
    printf("%s ", @__sh2_pa0[$__sh2_pa0_i .. ($__sh2_pa0_i + 1 - 1 < $__sh2_pa0_n ? $__sh2_pa0_i + 1 - 1 : $__sh2_pa0_n - 1)], @__sh2_pa0_pad);
}
$? = (($__sh2_pf_bad0 ? 1 : 0)) << 8; $CHILD_ERROR = $? >> 8;
print "\n";  # line 16
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
print "== More process substitution examples ==\n";
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp3 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
if (defined $__ps_tmp3) { $ENV{'__ps_tmp3'} = $__ps_tmp3; } else { delete $ENV{'__ps_tmp3'}; }
$? = (__sh_pipe_run(q{'echo' '-e' "a\\nc\\nb" | 'sort' > } . __sh_q($__ps_tmp3), "pipefail")) << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp4 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
if (defined $__ps_tmp4) { $ENV{'__ps_tmp4'} = $__ps_tmp4; } else { delete $ENV{'__ps_tmp4'}; }
$? = (__sh_pipe_run(q{'echo' '-e' "a\\nb\\nd" | 'sort' > } . __sh_q($__ps_tmp4), "pipefail")) << 8; $CHILD_ERROR = $? >> 8;
{ my $__rc = 0; my @__a = split(/\n/, do { local $INPUT_RECORD_SEPARATOR = undef; open(my $__f, '<', $__ps_tmp3) or die "diff: $__ps_tmp3: $ERRNO"; my $__c = <$__f>; close $__f; $__c }, -1); pop @__a if @__a && $__a[-1] eq q{}; my @__b = split(/\n/, do { local $INPUT_RECORD_SEPARATOR = undef; open(my $__g, '<', $__ps_tmp4) or die "diff: $__ps_tmp4: $ERRNO"; my $__c = <$__g>; close $__g; $__c }, -1); pop @__b if @__b && $__b[-1] eq q{}; my @__dp; $__dp[0] = [ (0) x (@__b + 1) ]; for my $__i (0..$#__a) { $__dp[$__i+1][0] = 0; for my $__j (0..$#__b) { if ($__a[$__i] eq $__b[$__j]) { $__dp[$__i+1][$__j+1] = $__dp[$__i][$__j] + 1; } else { $__dp[$__i+1][$__j+1] = ($__dp[$__i][$__j+1] > $__dp[$__i+1][$__j]) ? $__dp[$__i][$__j+1] : $__dp[$__i+1][$__j]; } } } my ($__i, $__j) = ($#__a, $#__b); my @__ops; while ($__i >= 0 && $__j >= 0) { if ($__a[$__i] eq $__b[$__j]) { unshift @__ops, [0, $__i, $__j]; $__i--; $__j--; } elsif ($__dp[$__i][$__j+1] >= $__dp[$__i+1][$__j]) { unshift @__ops, [-1, $__i, $__j]; $__i--; } else { unshift @__ops, [1, $__i, $__j]; $__j--; } } while ($__i >= 0) { unshift @__ops, [-1, $__i, -1]; $__i--; } while ($__j >= 0) { unshift @__ops, [1, -1, $__j]; $__j--; }  my $__is_out = 0; my $__fh = \*STDOUT; my $__changed = 0; my $__idx = 0; my $__common = 0; my $__common2 = 0; while ($__idx < @__ops) { if ($__ops[$__idx][0] == 0) { $__common = $__ops[$__idx][1] + 1; $__common2 = $__ops[$__idx][2] + 1; $__idx++; next; } my @__dels; my @__adds; my $__last_a = -1; my $__last_b = -1; while ($__idx < @__ops && $__ops[$__idx][0] != 0) { if ($__ops[$__idx][0] == -1) { push @__dels, $__ops[$__idx][1]; $__last_a = $__ops[$__idx][1]; } else { push @__adds, $__ops[$__idx][2]; $__last_b = $__ops[$__idx][2]; } $__idx++; } $__changed = 1; my ($__a1, $__a2) = @__dels ? ($__dels[0] + 1, $__dels[-1] + 1) : (0, 0); my ($__b1, $__b2) = @__adds ? ($__adds[0] + 1, $__adds[-1] + 1) : (0, 0); my $__astr = $__a1 == $__a2 ? "$__a1" : "$__a1,$__a2"; my $__bstr = $__b1 == $__b2 ? "$__b1" : "$__b1,$__b2"; my $__opch = (@__dels && @__adds) ? "c" : (@__dels ? "d" : "a"); my $__hdr; if ($__opch eq "c") { $__hdr = "$__astr$__opch$__bstr"; } elsif ($__opch eq "d") { $__hdr = "$__astr$__opch" . $__common2; } else { my $__apos = $__common; $__hdr = "$__apos$__opch$__bstr"; } print $__fh "$__hdr\n"; for my $__k (@__dels) { print $__fh "< $__a[$__k]\n"; } if (@__dels && @__adds) { print $__fh "---\n"; } for my $__k (@__adds) { print $__fh "> $__b[$__k]\n"; } } $__rc = $__changed ? 1 : 0; close $__fh if $__is_out; $? = ($__rc) << 8; $CHILD_ERROR = $? >> 8; } if ($CHILD_ERROR == 0) {
    do { unlink($__ps_tmp3, $__ps_tmp4); $? = 0 << 8; $CHILD_ERROR = $? >> 8; };
}
if (($? >> 8) != 0) {
    print "Files differ\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}
$__ps_tmp5 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp5 or die "Cannot write file: $!\n";
print {$__fh} "name1\nname2\n";
close $__fh;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$__ps_tmp6 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp6 or die "Cannot write file: $!\n";
print {$__fh} "value1\nvalue2\n";
close $__fh;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
__sh_uu_run('paste', $__ps_tmp5, $__ps_tmp6);$? = ($__sh_uu_rc) << 8; $CHILD_ERROR = $? >> 8;
do { unlink($__ps_tmp5, $__ps_tmp6); $? = 0 << 8; $CHILD_ERROR = $? >> 8; };

exit $? >> 8;
