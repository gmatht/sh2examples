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

$? = 0 << 8;  # line 4
if ((__sh_str($__sh_args[0])) =~ /^(?:[a-z].*)$/) {
    print "Lowercase start\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:[A-Z].*)$/) {
    print "Uppercase start\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:[0-9].*)$/) {
    print "Number start\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:.)$/) {
    print "Single character\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
    print "Something else\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
