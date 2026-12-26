#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $ch;
my $i;
my $len;
my $s;

sub print_chars {
    $s = $_[0];
    $i = "0";
    $len = $_[1];
    while (($i < $len)) {
        $ch = substr($s, "\$i", "1");
        printf("%s", $ch);
        $i = ($i + 1);
    }
    say join(' ', "");
}
print_chars("HELLOWORLD", "10");
