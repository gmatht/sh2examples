#!/usr/bin/env perl
use strict;
use warnings;
my $var;

$var = "test";
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv2, ">&", \*STDERR) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "the body\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDERR, ">", "&1") or die;
        open(STDOUT, ">", "/dev/null") or die;
    # TODO(unsupported): subshell
    {
        # TODO(unsupported): builtin eval
    };
        open(STDIN, "<&", $__sv0);
        open(STDERR, ">&", $__sv2);
        open(STDOUT, ">&", $__sv1);
}
printf("heredoc+subshell+redirect ran OK\n", );
printf("%s=[%s]\n", "var", $var);
# 2 construct(s) lowered to TODO markers
