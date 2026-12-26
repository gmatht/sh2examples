#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $tmpf;

$tmpf = "/tmp/" . $$ . ".txt";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", $tmpf) or die;
    say join(' ', "hello");
        open(STDOUT, ">&", $__sv1);
}
system("cat", $tmpf);
unlink "\$tmpf";
