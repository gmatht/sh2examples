#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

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

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $outer_var;
my $outer;
my $inner_var;
my $inner;
my $result;

sub outer_func {  # line 4
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $outer_var = "outer";
        *inner_func = sub {
        local @__sh_args = @_;
        my $__argc = @__sh_args;
        my $inner_var = "inner";
        $? = 0 << 8;
        say "Outer: " . __sh_str((($outer_var // ''))) . ", Inner: " . __sh_str((($inner_var // '')));
        $? = 0 << 8;
        $result = (int((__sh_num(__sh_num(($outer_var // ''))) + __sh_num(__sh_num(($inner_var // ''))))) // '');
        say "Result: " . __sh_str(($result));
        $? = 0 << 8;
    };
    inner_func();
}
outer_func();  # line 20

exit $? >> 8;
