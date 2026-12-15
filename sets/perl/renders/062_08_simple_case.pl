#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

print "Testing simple case patterns...\n";
$? = 0 << 8;
$? = 0 << 8;  # line 5
if ((__sh_str($__sh_args[0])) =~ /^(?:test)$/) {
    print "Matched test\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
    print "Default case\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
