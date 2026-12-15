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

print "Invalid configuration " . "`" . __sh_str(($__sh_args[0])) . "\\': more than four components\n";  # line 3
$? = 0 << 8;
exit "1";  # line 4

exit $? >> 8;
