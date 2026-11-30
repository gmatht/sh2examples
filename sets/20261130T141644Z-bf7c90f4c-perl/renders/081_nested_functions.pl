#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $msg;
my $hello;

sub outer {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $msg = "hello";
        *inner = sub {
        local @__sh_args = @_;
        my $__argc = @__sh_args;
        say ($msg // '');
        $? = 0 << 8;
    };
    inner();
}
outer();  # line 10

exit $? >> 8;
