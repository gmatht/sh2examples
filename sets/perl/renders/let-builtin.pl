#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

{
    $i = ($i = ($i + 1));
};
say join(' ', join(' ', split(' ', $i)));
