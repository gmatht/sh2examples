#!/usr/bin/env perl
use strict;
use warnings;
my $d;
my $f;

$d = qx{'mktemp' '-d'};
chdir($d) or die "cd: $!\n";
$f = "test.py";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDOUT, ">", "test.py") or die;
        my $__hs = "def foo():\n    if True:\n        return {\"key\": \"value\"}\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDOUT, ">&", $__sv1);
        open(STDIN, "<&", $__sv0);
}
# TODO(unsupported): capture body stmt
printf("wrote %d bytes to %s\n", qx{}, "test.py");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
