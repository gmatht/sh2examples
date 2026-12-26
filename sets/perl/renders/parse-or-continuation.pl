#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub die {
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", "&2") or die;
        say join(' ', @ARGV);
            open(STDOUT, ">&", $__sv1);
    }
    exit "1";
}
(((system("cd", "/tmp")) == 0) || ((die("Could not cd")) == 0));
