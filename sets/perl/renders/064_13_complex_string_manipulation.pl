#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $basename;
my $extension;
my $filename;
my $lowercase;
my $uppercase;

$filename = "my_file.txt";
$basename = do { my $__t = $filename; $__t =~ s{\..*$}//; $__t };
$extension = do { my $__t = $filename; $__t =~ s{^.*?\.}//; $__t };
$uppercase = "MY_FILE.TXT";
$lowercase = "my_file.txt";
say join(' ', "Basename: " . $basename);
say join(' ', "Extension: " . $extension);
say join(' ', "Uppercase: " . $uppercase);
say join(' ', "Lowercase: " . $lowercase);
