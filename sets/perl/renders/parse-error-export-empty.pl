#!/usr/bin/env perl
use strict;
use warnings;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$ENV{ENV} = "";  # line 3
$? = 0 << 8;
print("ENV=[" . __sh_str(($ENV{ENV})) . "]\n");  # line 4
$? = 0 << 8;

exit $? >> 8;
