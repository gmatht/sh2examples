#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $inner_var;
my $outer_var;
my $result;

sub outer_func {
    # TODO(unsupported): local
    sub inner_func {
        # TODO(unsupported): local
        say join(' ', "Outer: " . $outer_var . ", Inner: " . $inner_var);
        $result = ($outer_var + $inner_var);
        say join(' ', "Result: " . $result);
    }
    inner_func();
}
outer_func();
# 2 construct(s) lowered to TODO markers
