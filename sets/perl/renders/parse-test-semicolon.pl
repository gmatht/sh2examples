#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $file;
my $var;

$var = "set";
$file = qx{'mktemp'};
if (1) {
    say join(' ', "var is set");
}
((-f ($file)) && ((system("echo", "file exists")) == 0));
unlink "\$file";
