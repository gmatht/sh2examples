#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((-f ("/etc/passwd"))) {
    qx{'cat' '/etc/passwd' | 'head' '-3' | 'cut' '-d' ':' '-f' '1'};
} else {
    say join(' ', "not found");
}
say join(' ', "exit: " . (($? >> 8)));
