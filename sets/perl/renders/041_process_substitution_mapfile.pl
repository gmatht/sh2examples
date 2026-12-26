#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $lines;
my @lines;

# TODO(unsupported): set options
say join(' ', "== readarray/mapfile ==");
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        printf("x\ny\n", );
            open(STDOUT, ">&", $__sv1);
    }
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $__ps_tmp0) or die;
        system("mapfile", "-t", "lines");
            open(STDIN, "<&", $__sv0);
    }
};
printf("%s ", @lines);
say "";
# 2 construct(s) lowered to TODO markers
