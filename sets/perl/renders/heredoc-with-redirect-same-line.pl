#!/usr/bin/env perl
use strict;
use warnings;
my $tmpf;

$tmpf = qx{'mktemp' '/tmp/heredoc_with_redirect_same_line.XXXXXX'};
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "hello world\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDOUT, ">", $tmpf) or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
        open(STDOUT, ">&", $__sv1);
}
printf("heredoc+same-line-redirect content=[%s]\n", qx{'cat' \$(\$tmpf)});
unlink "\$tmpf";
