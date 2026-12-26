#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub test {
    say join(' ', "hello world");
    $ENV{RESULT} = qx{'echo' 'test'};
}
printf("%s=[%s]\n", "RESULT", $ENV{RESULT});
