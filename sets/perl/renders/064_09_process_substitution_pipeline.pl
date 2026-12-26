#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;

{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        qx{'cut' '-d' ':' '-f' '1' '/etc/passwd' | 'sort'};
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        qx{'cut' '-d' ':' '-f' '3' '/etc/passwd' | 'sort' '-n'};
            open(STDOUT, ">&", $__sv1);
    }
    qx{'paste' \$__ps_tmp0 \$__ps_tmp1 | 'head' '-10'};
};
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
