#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{INTERPRETER_UNDER_TEST} = qx{'command' '-v' \$((((\$ARGV[0] // "") ne "") ? \$ARGV[0] : "python3"))};
if ((!($ENV{INTERPRETER_UNDER_TEST} != ""))) {
    say join(' ', "Interpreter must be the command line argument.");
    exit "4";
}
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "print('Hello from embedded Python')\n";
        open(STDIN, "<", \$__hs) or die;
    # TODO(unsupported): exec cmd
        open(STDIN, "<&", $__sv0);
}
# 1 construct(s) lowered to TODO markers
