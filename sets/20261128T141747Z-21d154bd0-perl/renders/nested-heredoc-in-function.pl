#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub show_help {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    print("Usage: script [options]\n");$? = 0 << 8;
}
show_help();  # line 8
print("exit: " . (($? >> 8)), "\n");  # line 10
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
