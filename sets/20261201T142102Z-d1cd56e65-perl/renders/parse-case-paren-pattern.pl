#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 2
if ((__sh_str($__sh_args[0])) =~ /^(?:start)$/) {
    print "starting\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:stop)$/) {
    print "stopping\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
    print "unknown\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
