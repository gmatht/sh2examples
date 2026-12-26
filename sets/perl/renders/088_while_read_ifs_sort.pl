#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/088_data.txt") or die;
    say join(' ', "b:2");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">>", "/tmp/088_data.txt") or die;
    say join(' ', "a:1");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">>", "/tmp/088_data.txt") or die;
    say join(' ', "c:3");
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): capture body stmt
qx{ | 'sort' '-n'};
unlink "\"/tmp/088_data.txt\"";
# 1 construct(s) lowered to TODO markers
