#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $s;

$s = "0";
{
    $i = "0";
    while (($i < 100)) {
        $s = ($s + $i);
        $i = ($i + 1);
    }
};
say join(' ', "sum=" . $s);
