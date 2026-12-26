#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $path;

$path = "/usr/local/bin";
say join(' ', do { my $__t = $path; $__t =~ s{/.*?$}//; $__t });
say join(' ', do { my $__t = $path; $__t =~ s{^.*/}//; $__t });
