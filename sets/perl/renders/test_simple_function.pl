#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $file;
my $size;

sub get_file_size {
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "File " . $file . " has " . $size . " bytes");
}
get_file_size("test_simple_function.sh");
# 2 construct(s) lowered to TODO markers
