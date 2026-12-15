#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $i;

$i = ("0" // '');  # line 5
$? = (((($i++)) != 0) ? 0 : 1) << 8;
say "post0=" . __sh_str((($? >> 8)));  # line 7
$? = 0 << 8;
$? = ((((++$i)) != 0) ? 0 : 1) << 8;
say "pre=" . __sh_str((($? >> 8)));  # line 9
$? = 0 << 8;
$i = ("5" // '');  # line 10
$? = (((($i++)) != 0) ? 0 : 1) << 8;
say "post5=" . __sh_str((($? >> 8)));  # line 12
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
