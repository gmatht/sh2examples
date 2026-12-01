#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub INFO {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    say "hello " . __sh_str((join(' ', @__sh_args)));
    $? = 0 << 8;
    $? = 0 << 8;
}
INFO("test");

exit $? >> 8;
