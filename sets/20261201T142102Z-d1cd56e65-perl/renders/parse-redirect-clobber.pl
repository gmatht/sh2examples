#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $tmpf;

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
sub __sh_uu_capture {
    my @argv = @_;
    if ($__SH_UU && ($__SH_UU_OK{ $argv[0] // '' } // 0)) {
        # Capture = fd-1 redirect to a temp file around the IN-PROCESS
        # uu_run call (the fd redirect is what the C wrapper's drain
        # thread exists for; a temp file cannot fill, so no deadlock).
        my $tmpf = "/tmp/sh2_uu_${$}_" . ($__SH_UU_SEQ++) . ".cap";
        open(my $saved, '>&', \*STDOUT) or do { $__sh_uu_rc = 127; return ''; };
        open(STDOUT, '>', $tmpf) or do { $__sh_uu_rc = 127; return ''; };
        my $rc = eval { __sh_uu_run_ffi($argv[0], scalar(@argv), \@argv) };
        open(STDOUT, '>&', $saved) or do { $__sh_uu_rc = 127; return ''; };
        close($saved);
        $__sh_uu_rc = defined $rc ? $rc : 127;
        my $out = '';
        if (open(my $rf, '<', $tmpf)) { $out = do { local $/; <$rf> } // ''; close $rf; }
        unlink $tmpf;
        return $out;
    }
    my $out = do {
        open(my $fh, '-|', @argv) or do { $__sh_uu_rc = 127; return ''; };
        my $r = do { local $/; <$fh> };
        close $fh;
        $r;
    };
    $__sh_uu_rc = $? >> 8;
    return $out // '';
}
# __SH_RUN_EXT_END

$tmpf = do { my $_r = __sh_uu_capture('mktemp', '/tmp/clobber_test.XXXXXX'); $CHILD_ERROR = $__sh_uu_rc; $_r =~ s/\n+\z//; $_r; };  # line 5
open(my $__sh2_rfh0, '>', $tmpf) or die "Cannot write to : $!\n";  # line 6
my $__sh2_rsel0 = select($__sh2_rfh0);
$| = 1;
print("");
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
select($__sh2_rsel0); close($__sh2_rfh0);
print("clobber file exists=" . (do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     do { my $__sh_ok = (-f __sh_str($tmpf)); $? = ($__sh_ok ? 0 : 1) << 8; $CHILD_ERROR = $? >> 8; if ($__sh_ok) { print "yes\n";  # line 7
$? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_ok = ($CHILD_ERROR == 0); } if (!$__sh_ok) { print "no\n";
$? = 0 << 8; $CHILD_ERROR = $? >> 8; $__sh_ok = ($CHILD_ERROR == 0); } };
;; } $__cap =~ s/\n+\z//; $__cap }) . "\n");
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
do { unlink($tmpf); $? = 0 << 8; $CHILD_ERROR = $? >> 8; };  # line 8

exit $? >> 8;
