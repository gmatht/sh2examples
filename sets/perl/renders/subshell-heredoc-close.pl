#!/usr/bin/env perl
use strict;
use warnings;
my $var;

$var = "hello";
# TODO(unsupported): subshell
{
    # TODO(unsupported): redirect specs
    do {
    system("cat");
};
};
# TODO(unsupported): builtin eval
printf("var after eval=[%s]\n", $var);
# 3 construct(s) lowered to TODO markers
