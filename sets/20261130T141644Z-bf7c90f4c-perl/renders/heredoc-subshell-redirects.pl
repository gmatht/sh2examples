#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $var;

$var = ("test" // '');  # line 3
$? = 0 << 8;print("heredoc+subshell+redirect ran OK\n");  # line 7
$? = 0 << 8;
print("var" . "=[" . __sh_str(($var)) . "]\n");
$? = 0 << 8;

exit $? >> 8;
