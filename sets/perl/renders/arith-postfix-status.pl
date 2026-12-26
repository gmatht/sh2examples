#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

$i = "0";
{
    $i = ($i++);
};
say join(' ', "post0=" . (($? >> 8)));
{
    $i = (++$i);
};
say join(' ', "pre=" . (($? >> 8)));
$i = "5";
{
    $i = ($i++);
};
say join(' ', "post5=" . (($? >> 8)));
