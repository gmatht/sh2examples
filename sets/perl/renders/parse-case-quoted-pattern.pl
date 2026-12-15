#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $i;

$? = 0 << 8;  # line 5
if ((__sh_str(($i // ''))) =~ /^(?:.*'
'.*|.*'&'.*|.*''.*|.*'\|'.*)$/) {
    print "match\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
