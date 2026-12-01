#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__nocasematch = 0;
my $__sh2_tc0;

$__sh2_tc0 = "hello";
$CHILD_ERROR = ((($__nocasematch) ? lc(__sh_str($__sh2_tc0)) eq lc('hello') : __sh_str($__sh2_tc0) eq 'hello')) ? 0 : 1;
if ((($__nocasematch) ? lc(__sh_str($__sh2_tc0)) eq lc('hello') : __sh_str($__sh2_tc0) eq 'hello')) {
    print "match\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
