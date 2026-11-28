#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $n;
my $i;
my $result;

sub factorial {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $n = $__sh_args[0];
        my $result = "1";
    my $i;
    $i = int($i=2);
    my $__sh_loop_rc0 = 0;
    while (($i <= $n)) {
        $result = int(($result * $i));
        $? = (((($i++)) != 0) ? 0 : 1) << 8;
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
    return $result;
}
say factorial("5");
say factorial("6");
$? = 0 << 8;

exit $? >> 8;
