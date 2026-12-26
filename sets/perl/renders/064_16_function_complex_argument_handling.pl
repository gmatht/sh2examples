#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $count;
my $file;
my $files;
my @files;

sub process_files {
    # TODO(unsupported): local
    $count = "0";
    for my $__loop_file (@files) {
        $file = $__loop_file;
        if ((-f ($file))) {
            {
                $count = ($count++);
            };
            say join(' ', "Processing: " . $file);
        }
    }
    say join(' ', "Total files processed: " . $count);
}
process_files("file1.txt", "file2.txt", "nonexistent.txt");
# 1 construct(s) lowered to TODO markers
