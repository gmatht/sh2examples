#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
use English qw(-no_match_vars $ERRNO $EVAL_ERROR $INPUT_RECORD_SEPARATOR $OS_ERROR $PROGRAM_NAME);

my $__ps_tmp0;
my @lines;

print "== readarray/mapfile ==\n";
$? = 0 << 8;
$__ps_tmp0 = do { my $__sh_cap; $__sh_cap = do { require File::Temp; (File::Temp::tempfile('sh2_ps_XXXXXX', TMPDIR => 1, UNLINK => 0))[1] }; $? = 0 << 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap };
open my $__fh, '>', $__ps_tmp0 or die "Cannot write file: $!\n";
print {$__fh} "x\ny\n";
close $__fh;
$? = 0 << 8;
@lines = do { open(my $__mf, '<', $__ps_tmp0) or die "mapfile: $ERRNO"; my @__l; my $__i = 0; while (my $__line = <$__mf>) { if ($__i < 0) { $__i++; next; } chomp $__line; push @__l, $__line; } close($__mf); @__l }; $? = 0 << 8;
do { unlink($__ps_tmp0); $? = 0 << 8; };
my $__sh2_pf_bad0 = 0;  # line 8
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
$? = (($__sh2_pf_bad0 ? 1 : 0)) << 8;
print "\n";  # line 8
$? = 0 << 8;

exit $? >> 8;
