#!/usr/bin/env perl
use strict;
use warnings;
my $testvar;

if (("x") =~ m{^(?:\$\(echo "pattern"\))$}) {
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", "/dev/null") or die;
        $testvar = undef;
            open(STDOUT, ">&", $__sv1);
    }
}
