#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $result1;
my $result2;

say join(' ', "Testing system calls with builtin commands");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "a.txt") or die;
    printf("a\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "b.txt") or die;
    printf("b\n", );
        open(STDOUT, ">&", $__sv1);
}
mkdir("\"sub\"") unless -d "\"sub\"";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "sub/c.txt") or die;
    printf("c\n", );
        open(STDOUT, ">&", $__sv1);
}
$result1 = qx{'ls' '-A'};
$result2 = qx{'find' '.' '-name' '*.txt'};
say join(' ', "Results:");
say join(' ', $result1);
say join(' ', $result2);
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 1 construct(s) lowered to TODO markers
