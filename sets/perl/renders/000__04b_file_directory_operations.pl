#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $file_list;
my $found_files;

say join(' ', "=== File and Directory Operations ===");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "a.sh") or die;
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
        open(STDOUT, ">", "sub/c.sh") or die;
    printf("c\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", ".hidden") or die;
    printf("x\n", );
        open(STDOUT, ">&", $__sv1);
}
$file_list = qx{'ls' '-A'};
say join(' ', "File listing:");
say join(' ', $file_list);
$found_files = qx{'find' '.' '-name' '*.sh' '-type' 'f'};
say join(' ', "Found shell scripts:");
say join(' ', $found_files);
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
say join(' ', "=== File and Directory Operations Complete ===");
# 1 construct(s) lowered to TODO markers
