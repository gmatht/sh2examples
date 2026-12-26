#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $complex_var;

say join(' ', "Testing complex parameter expansions...");
$complex_var = "hello world";
say join(' ', do { my $__t = $complex_var; $__t =~ s{^.*o}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{^.*?o}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{o.*$}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{o.*?$}//; $__t });
