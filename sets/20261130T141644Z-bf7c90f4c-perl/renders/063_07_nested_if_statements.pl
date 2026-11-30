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
my $file;
my @array;

if ((((__sh_str(($var // '')) =~ /^[0-9]+$/) && ($var > 0)) && -f __sh_str(($file // '')))) {
    if (((join((defined($ENV{IFS}) && length($ENV{IFS})) ? substr($ENV{IFS}, 0, 1) : ' ', @array) =~ /value/) || (scalar(@array) > 5))) {
        $CHILD_ERROR = (length("$(echo")) ? 0 : 1;
        if (length("$(echo")) {
            print "Deeply nested condition met\n";
            $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        } else {
            $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        }
    } else {
        $? = 0 << 8; $CHILD_ERROR = $? >> 8;
    }
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
