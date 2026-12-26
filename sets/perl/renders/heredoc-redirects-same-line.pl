#!/usr/bin/env perl
use strict;
use warnings;
my $tmpf;

$tmpf = qx{'mktemp' '/tmp/heredoc_redirect_same_line.XXXXXX'};
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv2, ">&", \*STDERR) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "body\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDERR, ">", "&1") or die;
        open(STDOUT, ">", $tmpf) or die;
    # TODO(unsupported): subshell
    {
        print "hello";
    };
        open(STDIN, "<&", $__sv0);
        open(STDERR, ">&", $__sv2);
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): capture body stmt
printf("heredoc+redirects output=[%s]\n", qx{});
unlink "\$tmpf";
# 2 construct(s) lowered to TODO markers
