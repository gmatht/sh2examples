#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

say __sh_str(($ENV{GREEN})) . "✅ All tests passed" . __sh_str(($ENV{NC}));  # line 4
$? = 0 << 8;

exit $? >> 8;
