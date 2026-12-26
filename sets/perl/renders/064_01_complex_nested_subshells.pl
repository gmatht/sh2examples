#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $__ps_tmp3;

{
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        {
            # TODO(unsupported): capture body stmt
            $__ps_tmp0 = qx{};
            {
                    open(my $__sv1, ">&", \*STDOUT) or die;
                    open(STDOUT, ">", $__ps_tmp0) or die;
                qx{'grep' '-v' '^#' '/etc/passwd' | 'cut' '-d' ':' '-f' '1'};
                    open(STDOUT, ">&", $__sv1);
            }
            system("sort", $__ps_tmp0);
        };
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp3 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp3) or die;
        {
            # TODO(unsupported): capture body stmt
            $__ps_tmp2 = qx{};
            {
                    open(my $__sv1, ">&", \*STDOUT) or die;
                    open(STDOUT, ">", $__ps_tmp2) or die;
                qx{'grep' '-v' '^#' '/etc/group' | 'cut' '-d' ':' '-f' '1'};
                    open(STDOUT, ">&", $__sv1);
            }
            system("sort", $__ps_tmp2);
        };
            open(STDOUT, ">&", $__sv1);
    }
    system("diff", $__ps_tmp1, $__ps_tmp3);
};
say join(' ', "done: " . (($? >> 8)));
# 4 construct(s) lowered to TODO markers
