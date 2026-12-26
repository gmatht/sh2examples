#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): test shape ["\\(!", "-h", "\"/path\"", "-a", "-d", "\"/path\"", "-a", "-f", "\"/path/file\"", "\\)", "-o", "\\(", "-h", "\"/path\"", "-a", "\"$(readlink \"", "/path\")\"=\"target\"\\)"]
# TODO(unsupported): test shape ["\\(!", "-h", "\"/path\"", "-a", "-d", "\"/path\"", "-a", "-f", "\"/path/file\"", "\\)", "-o", "\\(", "-h", "\"/path\"", "-a", "\"$(readlink \"", "/path\")\"=\"target\"\\)"]
if ((0 && ((system("dpkg", "--compare-versions", "--", "1.0", "le", "2.0")) == 0))) {
    say join(' ', "complex condition met");
}
# 2 construct(s) lowered to TODO markers
