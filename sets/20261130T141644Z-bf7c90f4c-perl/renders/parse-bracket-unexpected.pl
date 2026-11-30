#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$CHILD_ERROR = (-f __sh_str($ENV{CONF})) ? 0 : 1;
if (-f __sh_str($ENV{CONF})) {
    print "exists\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
