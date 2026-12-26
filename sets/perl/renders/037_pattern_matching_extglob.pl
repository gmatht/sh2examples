#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $f1;
my $f2;

# TODO(unsupported): set options
say join(' ', "== extglob ==");
# TODO(unsupported): shopt
1;
$f1 = "file.js";
$f2 = "thing.min.js";
((("file.js") =~ m{^!\(.*\.min\)\.js$}) && ((system("echo", "f1-ok")) == 0));
((("thing.min.js") =~ m{^!\(.*\.min\)\.js$}) || ((system("echo", "f2-filtered")) == 0));
# 2 construct(s) lowered to TODO markers
