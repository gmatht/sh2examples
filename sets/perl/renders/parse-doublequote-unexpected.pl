#!/usr/bin/env perl
use strict;
use warnings;
my $OPTIONS_SPEC;

$OPTIONS_SPEC = ("--branch=<newname> " // '');
$ENV{OPTIONS_SPEC} = ${OPTIONS_SPEC} if exists $ENV{OPTIONS_SPEC};
print("OPTIONS_SPEC=[--branch=<newname> ]\n");
$? = 0 << 8;

exit $? >> 8;
