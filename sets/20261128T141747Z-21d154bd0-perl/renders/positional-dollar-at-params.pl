#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $a;

sub show {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    print("count=" . (scalar(@__sh_args)), "\n");
    $? = 0 << 8;
        print("all=" . (join(' ', @__sh_args)), "\n");
    $? = 0 << 8;
        my $__sh_loop_rc0 = 0;
    for my $__a ((@__sh_args)) {
        $a = $__a;
        say "arg=$a";
        $? = 0 << 8;
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
}
show("one", "two three", "four");

exit $? >> 8;
