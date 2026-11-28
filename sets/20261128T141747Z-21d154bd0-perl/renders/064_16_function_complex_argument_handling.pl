#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $file;
my $count;
my @files;

sub process_files {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my @files = (@__sh_args);
        my $count = "0";
    my $__sh_loop_rc0 = 0;
    for my $__file ((@files)) {
        $file = $__file;
        $CHILD_ERROR = (-f $file) ? 0 : 1;
        if (-f $file) {
            $? = (((($count++)) != 0) ? 0 : 1) << 8; $CHILD_ERROR = $? >> 8;
            say "Processing: $file";
            $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        } else {
            $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        }
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8; $CHILD_ERROR = $? >> 8;
    say "Total files processed: $count";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}
process_files("file1.txt", "file2.txt", "nonexistent.txt");

exit $? >> 8;
