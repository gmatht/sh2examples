#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $matched;

# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        print join(' ', "error\\nwarning");
        print "\n";
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): pipeline stmt
};
# TODO(unsupported): pipeline stmt
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  grep_exit: " . (($? >> 8)));
say join(' ', "  match_count: " . $matched);
# 9 construct(s) lowered to TODO markers
