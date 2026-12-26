#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $configfile;
my $opt;
my $tmp;

if (($opt) =~ m{^(?:"")$}) {
} elsif (($opt) =~ m{^(?:configfile=.*)$}) {
    $tmp = do { my $__t = $opt; $__t =~ s{^.*=}//; $__t };
} elsif (($opt) =~ m{^(?:.*)$}) {
    say join(' ', "default");
}
printf("%s=[%s]\n", "tmp", $tmp);
printf("%s=[%s]\n", "configfile", $configfile);
