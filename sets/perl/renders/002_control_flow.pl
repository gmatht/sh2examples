#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

if ((-f ("file.txt"))) {
    say join(' ', "File exists");
} else {
    say join(' ', "File does not exist");
}
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    say join(' ', "Number: " . $i);
}
while (($i < 10)) {
    say join(' ', "Counter: " . $i);
    $i = ($i + 1);
}
sub greet {
    return "Hello, " . $_[0] . "!";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# 1 construct(s) lowered to TODO markers
