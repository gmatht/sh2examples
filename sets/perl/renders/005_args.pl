#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;

say join(' ', "== Argument count ==");
say join(' ', scalar(@ARGV));
say join(' ', "== Arguments ==");
for my $__loop_a (@ARGV) {
    $a = $__loop_a;
    say join(' ', "Arg: " . $a);
}
