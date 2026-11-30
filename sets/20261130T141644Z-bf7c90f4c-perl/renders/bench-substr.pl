#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

say "sub=" . __sh_str((join(' ', "cde")));
$? = 0 << 8;

exit $? >> 8;
