#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__nocasematch = 0;

$? = (((($__nocasematch) ? lc('abc') eq lc('abc') : 'abc' eq 'abc')) ? 0 : 1) << 8;  # line 3
say "eq=" . __sh_str((($? >> 8)));  # line 3
$? = 0 << 8;
$? = (((!((($__nocasematch) ? lc('abc') eq lc('xyz') : 'abc' eq 'xyz')))) ? 0 : 1) << 8;  # line 4
say "ne=" . __sh_str((($? >> 8)));  # line 4
$? = 0 << 8;
$? = (('5' < '10') ? 0 : 1) << 8;  # line 5
say "lt=" . __sh_str((($? >> 8)));  # line 5
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
