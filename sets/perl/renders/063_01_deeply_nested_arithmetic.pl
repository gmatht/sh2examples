#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;
my $b;
my $c;
my $d;
my $e;
my $f;
my $g;
my $h;
my $i;
my $j;
my $k;
my $l;
my $m;
my $n;
my $result;

{
    $a = "10";
    $b = "3";
    $c = "8";
    $d = "2";
    $e = "7";
    $f = "2";
    $g = "2";
    $h = "3";
    $i = "4";
    $j = "1";
    $k = "6";
    $l = "3";
    $m = "5";
    $n = "2";
};
$result = (((int(((($a + $b) * ($c - $d))) / (($e % $f))) + ($g ** $h)) - ($i << $j)) | (($k & $l) ^ ($m | $n)));
say join(' ', "Deeply nested arithmetic result: " . $result);
