#!/usr/bin/env perl
use strict;
use warnings;
my $f;

$f = "x.py";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDOUT, ">", "x.py") or die;
        my $__hs = "import re\nfunc_match = re.search(r'`([^`]+)`', line)\nif x == '\\'': pass\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDOUT, ">&", $__sv1);
        open(STDIN, "<&", $__sv0);
}
# TODO(unsupported): capture body stmt
printf("wrote %d bytes to %s\n", qx{}, "x.py");
# 1 construct(s) lowered to TODO markers
