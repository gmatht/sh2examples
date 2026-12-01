#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $V1;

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
# __SH_RUN_EXT_END

$V1 = do { my $__cap = ''; open my $__fh, '>', \$__cap or die; my $__old = select($__fh); my $__sh_pv = do { my $__capf = "/tmp/sh2_cap_3_$$"; { open(my $__capso, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', $__capf) or die "capture: $!\n"; my $__capold = select(STDOUT); { do { my @__o; for my $__l (split(/\n/, do { my $__capf = "/tmp/sh2_cap_2_$$"; { open(my $__capso, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', $__capf) or die "capture: $!\n"; my $__capold = select(STDOUT); { __sh_uu_run('grep', 'VERSION', '/some/file');$? = ($__sh_uu_rc) << 8; $CHILD_ERROR = $? >> 8;  # line 3
 ; } select($__capold); open(STDOUT, '>&', $__capso) or die "capture: $!\n"; close($__capso); } my $__cap = ''; if (open(my $__capfh, '<', $__capf)) { $__cap = do { local $/; <$__capfh> } // ''; close $__capfh; } unlink $__capf; $__cap =~ s/\n+\z//; $__cap }, -1)) { my @__f = split(' ', $__l); push @__o, @__f >= 1 ? $__f[1 - 1] : ''; } print join("\n", @__o), (@__o ? "\n" : ""); $? = 0 << 8; $CHILD_ERROR = $? >> 8; }; } select($__capold); open(STDOUT, '>&', $__capso) or die "capture: $!\n"; close($__capso); } my $__cap = ''; if (open(my $__capfh, '<', $__capf)) { $__cap = do { local $/; <$__capfh> } // ''; close $__capfh; } unlink $__capf; $__cap =~ s/\n+\z//; $__cap }; do { my @__o; for my $__l (split(/\n/, $__sh_pv, -1)) { $__l =~ s{"}{}g; push @__o, $__l; } print join("\n", @__o), (@__o ? "\n" : ""); $? = 0 << 8; $CHILD_ERROR = $? >> 8; }; close $__fh; select($__old); $__cap =~ s/\n+\z//; $__cap };
if (!($V1 ne "")) {
    $CHILD_ERROR = (-f '/etc/lsb-release') ? 0 : 1;
    if (-f '/etc/lsb-release') {
        $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        if ((__sh_str($ENV{DISTRIB_ID})) =~ /^(?:Ubuntu)$/) {
            $ENV{V2} = do { my $__cap = ''; open my $__fh, '>', \$__cap or die; my $__old = select($__fh); my $__sh_pv = do { my $__capf = "/tmp/sh2_cap_8_$$"; { open(my $__capso, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', $__capf) or die "capture: $!\n"; my $__capold = select(STDOUT); { do { my @__pl = split(/\n/, do { my $__capf = "/tmp/sh2_cap_7_$$"; { open(my $__capso, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', $__capf) or die "capture: $!\n"; my $__capold = select(STDOUT); { __sh_uu_run('dpkg', '-l', 'somepkg');$? = ($__sh_uu_rc) << 8; $CHILD_ERROR = $? >> 8;
 ; } select($__capold); open(STDOUT, '>&', $__capso) or die "capture: $!\n"; close($__capso); } my $__cap = ''; if (open(my $__capfh, '<', $__capf)) { $__cap = do { local $/; <$__capfh> } // ''; close $__capfh; } unlink $__capf; $__cap =~ s/\n+\z//; $__cap }); pop @__pl if @__pl && $__pl[-1] eq ''; @__pl = @__pl[(@__pl - 1)..$#__pl] if @__pl > 1; say join("\n", @__pl) if @__pl; $? = 0 << 8; $CHILD_ERROR = $? >> 8; }; } select($__capold); open(STDOUT, '>&', $__capso) or die "capture: $!\n"; close($__capso); } my $__cap = ''; if (open(my $__capfh, '<', $__capf)) { $__cap = do { local $/; <$__capfh> } // ''; close $__capfh; } unlink $__capf; $__cap =~ s/\n+\z//; $__cap }; my $__sh_pv2 = do { my $__capf = "/tmp/sh2_cap_9_$$"; { open(my $__capso, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', $__capf) or die "capture: $!\n"; my $__capold = select(STDOUT); { do { my @__o; for my $__l (split(/\n/, $__sh_pv, -1)) { my @__f = split(' ', $__l); push @__o, @__f >= 3 ? $__f[3 - 1] : ''; } print join("\n", @__o), (@__o ? "\n" : ""); $? = 0 << 8; $CHILD_ERROR = $? >> 8; }; } select($__capold); open(STDOUT, '>&', $__capso) or die "capture: $!\n"; close($__capso); } my $__cap = ''; if (open(my $__capfh, '<', $__capf)) { $__cap = do { local $/; <$__capfh> } // ''; close $__capfh; } unlink $__capf; $__cap =~ s/\n+\z//; $__cap }; do { my @__o; for my $__l (split(/\n/, $__sh_pv2, -1)) { if (index($__l, '-') >= 0) { my @__f = split(/\Q-\E/, $__l, -1); push @__o, @__f >= 1 ? $__f[1 - 1] : ''; } else { push @__o, $__l; } } print join("\n", @__o), (@__o ? "\n" : ""); $? = 0 << 8; $CHILD_ERROR = $? >> 8; }; close $__fh; select($__old); $__cap =~ s/\n+\z//; $__cap };
        }
    } else {
        $? = 0 << 8; $CHILD_ERROR = $? >> 8;
    }
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}
say __sh_str(($V1)) . " " . __sh_str(($ENV{V2}));  # line 13
$? = 0 << 8; $CHILD_ERROR = $? >> 8;

exit $? >> 8;
