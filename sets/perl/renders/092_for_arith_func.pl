#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $result;

sub factorial {
    # TODO(unsupported): local
    $result = "1";
    $i = undef;
    {
        $i = ($i = 2);
        while (system("let", "i <= n")) {
            $result = ($result * $i);
            $i = ($i++);
        }
    };
    return $result;
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# 3 construct(s) lowered to TODO markers
