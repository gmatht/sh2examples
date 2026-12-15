#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our $__sh2_last_bg = '';

say "background: " . __sh_str(($__sh2_last_bg));  # line 3
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
