#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

our $__SH2_AE;

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $n;

open(my $__sh2_rfh0, '>&', \*STDERR) or die "Cannot dup stderr: $!\n";  # line 3
close(STDERR); open(STDERR, '>', "/dev/null") or die "Cannot write to /dev/null: $!\n";
$n = ((__sh_num(__sh_num((do { no warnings; my $__t = ($__sh_args[0]); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))) + __sh_num(0)) // '');
open(STDERR, '>&', $__sh2_rfh0) or die "Cannot restore stderr: $!\n"; close($__sh2_rfh0);
if ($CHILD_ERROR == 0) {
    $? = (('($n)' eq '($__sh_args[0])') ? 0 : 1) << 8; $CHILD_ERROR = $? >> 8;
} else {
$CHILD_ERROR = $? >> 8;
}
print("n" . "=[" . __sh_str(($n)) . "]\n");
$? = 0 << 8; $CHILD_ERROR = $? >> 8;

exit $? >> 8;
