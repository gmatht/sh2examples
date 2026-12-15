#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $var;

$CHILD_ERROR = ((__sh_str(($var // '')) =~ /^(?s)..*$/)) ? 0 : 1;
if ((__sh_str(($var // '')) =~ /^(?s)..*$/)) {
    print "has chars\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
