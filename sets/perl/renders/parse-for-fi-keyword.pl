#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $lang;

for my $__loop_lang ("cs", "de", "es", "fi", "fr") {
    $lang = $__loop_lang;
    say join(' ', $lang);
}
