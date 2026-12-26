#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
open my $__fh, '>>', "\"src.txt\"";
close $__fh;
open my $__fh, '>>', "\"dest.txt\"";
close $__fh;
{
        open(my $__sv2, ">&", \*STDERR) or die;
        open(STDERR, ">", "/dev/null") or die;
    system("mv", "-Z", "src.txt", "dest.txt");
        open(STDERR, ">&", $__sv2);
}
say join(' ', "mv rc: " . (($? >> 8)));
unlink "\"src.txt\"", "\"dest.txt\"";
