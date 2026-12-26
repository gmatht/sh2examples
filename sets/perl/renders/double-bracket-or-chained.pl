#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((-d ("/efi/Default")) || (-d ("/boot/Default")))) {
    say join(' ', "found");
}
say join(' ', "exit: " . (($? >> 8)));
