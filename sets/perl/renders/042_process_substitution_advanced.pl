#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp2;
my $__ps_tmp3;

# TODO(unsupported): set options
say join(' ', "== More process substitution examples ==");
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    # TODO(unsupported): call and
    0;
} || ((system("echo", "Files differ")) == 0));
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp2 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp2) or die;
        print join(' ', "name1\\nname2");
        print "\n";
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp3 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp3) or die;
        print join(' ', "value1\\nvalue2");
        print "\n";
            open(STDOUT, ">&", $__sv1);
    }
    system("paste", $__ps_tmp2, $__ps_tmp3);
};
say join(' ', "status: " . "ok");
# 7 construct(s) lowered to TODO markers
