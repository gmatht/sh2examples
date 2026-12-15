#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

say ((__sh_str($ENV{PATH}) =~ s{:.*$}{}r));  # line 3
$? = 0 << 8;

exit $? >> 8;
