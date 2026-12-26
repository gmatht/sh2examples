#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv2, ">&", \*STDERR) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "first line\nsecond line\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDERR, ">", "&1") or die;
        open(STDOUT, ">", "/dev/null") or die;
    # TODO(unsupported): subshell
    {
        say join(' ', "test");
    };
        open(STDIN, "<&", $__sv0);
        open(STDERR, ">&", $__sv2);
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "after");
say join(' ', "done: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
