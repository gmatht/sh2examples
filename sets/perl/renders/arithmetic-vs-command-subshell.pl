#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $result;
my $echo;
my $test;

$result = ((do { print STDERR "$0: syntax error in expression (\"echo \\\"test\\\"\")\n"; undef }) // '');  # line 3
print("result=" . __sh_str((((defined($result) && length($result)) ? $result : "empty"))) . "\n");  # line 4
$? = 0 << 8;

exit $? >> 8;
