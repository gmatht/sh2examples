#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;

$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "file.txt") or die;
    printf("apple\napple\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "note.txt") or die;
    printf("hello.txt\n", );
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "s.sh") or die;
    printf("function f() { echo hi; }\n", );
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): pipeline stmt
say "";
qx{'cat' 'file.txt' | 'sort' | 'uniq' '-c' | 'sort' '-n' '-r'};
say "";
qx{'find' '.' '-name' '*.sh' | 'xargs' 'grep' '-l' 'function' | 'tr' '-d' '\\\\\\\\/'};
say "";
# TODO(unsupported): pipeline stmt
say "";
qx{'cat' 'file.txt' | 'sort' | 'grep' 'hello'};
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 3 construct(s) lowered to TODO markers
