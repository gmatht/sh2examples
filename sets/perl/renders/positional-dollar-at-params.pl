#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;

sub show {
    say join(' ', "count=" . scalar(@ARGV));
    say join(' ', "all=" . @ARGV);
    for my $__loop_a (@ARGV) {
        $a = $__loop_a;
        say join(' ', "arg=" . $a);
    }
}
show("one", "two three", "four");
