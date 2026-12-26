#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;

$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "alpha") or die;
    printf("alpha\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "beta") or die;
    printf("beta\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "gamma") or die;
    printf("gamma\n", );
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "File list:");
qx{'ls' '-1' | 'head' '-3'};
say join(' ', "---");
say join(' ', "Count:");
# TODO(unsupported): pipeline stmt
say join(' ', "done");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
