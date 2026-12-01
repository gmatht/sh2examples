#!/usr/bin/env perl
use strict;
use warnings;
my $OPTIONS_SPEC;

$OPTIONS_SPEC = ("--help --version " // '');
$ENV{OPTIONS_SPEC} = ${OPTIONS_SPEC} if exists $ENV{OPTIONS_SPEC};
print("OPTIONS_SPEC=[--help --version ]\n");
$? = 0 << 8;

exit $? >> 8;
