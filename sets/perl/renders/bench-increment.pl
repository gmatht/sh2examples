#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__n;
my $i;

$i = "1";
{
    $__n = "0";
    while (($__n < 1000)) {
        {
            $i = ($i++);
        };
        $__n = ($__n + 1);
    }
};
say join(' ', "increment=" . $i);
