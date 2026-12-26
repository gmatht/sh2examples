#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $shared_val;

{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "lib_tmp.sh") or die;
    say join(' ', "shared_val=secret");
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): builtin .
say join(' ', "shared=" . $shared_val);
unlink "\"lib_tmp.sh\"";
# 1 construct(s) lowered to TODO markers
