#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $f1;
my $f2;
my $s;

# TODO(unsupported): set options
say join(' ', "== [[ pattern and regex ]]");
$s = "file.txt";
((("file.txt") =~ m{^.*\.txt$}) && ((system("echo", "pattern-match")) == 0));
((("file.txt") eq ("~^file\\.[a-z]+\$")) && ((system("echo", "regex-match")) == 0));
say join(' ', "== extglob ==");
# TODO(unsupported): shopt
1;
$f1 = "file.js";
$f2 = "thing.min.js";
((("file.js") =~ m{^!\(.*\.min\)\.js$}) && ((system("echo", "f1-ok")) == 0));
((("thing.min.js") =~ m{^!\(.*\.min\)\.js$}) || ((system("echo", "f2-filtered")) == 0));
say join(' ', "== nocasematch ==");
# TODO(unsupported): shopt
1;
((("Foo") eq ("foo")) && ((system("echo", "ci-match")) == 0));
# 3 construct(s) lowered to TODO markers
