#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $A;
my $C;

$A = (((__sh_str($ENV{B}) =~ s{\..*$}{}r)) // '');  # line 4
$ENV{A} = ${A} if exists $ENV{A};
$C = (((__sh_str($ENV{D}) =~ s{^.*?_}{}r)) // '');  # line 5
$ENV{C} = ${C} if exists $ENV{C};
say __sh_str(($A)) . " " . __sh_str(($C));  # line 6
$? = 0 << 8;

exit $? >> 8;
