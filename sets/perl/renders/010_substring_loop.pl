#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $ch;
my $i;
my $len;
my $s;

$s = "HELLOWORLD";
$i = "0";
$len = "10";
while (($i < $len)) {
    $ch = substr($s, "\$i", "1");
    printf("%s", $ch);
    $i = ($i + 1);
}
say join(' ', "");
