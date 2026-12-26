#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $param1;
my $param2;
my $param3;
my $result;

sub complex_function {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "Param1: " . $param1);
    say join(' ', "Param2: " . $param2);
    say join(' ', "Param3: " . $param3);
    # TODO(unsupported): local
    say join(' ', "Result: " . $result);
}
complex_function("test\"quote", "second_param", "third\"param");
# 4 construct(s) lowered to TODO markers
