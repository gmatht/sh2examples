#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;

{
    $x = ($x = 5);
};
{
    $x = ($x += 3);
};
say join(' ', join(' ', split(' ', $x)));
