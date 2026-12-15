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
my $input;
my $sanitized;
my $uppercase;

$input = (((defined($__sh_args[0]) && length($__sh_args[0])) ? $__sh_args[0] : "default_value") // '');  # line 4
$sanitized = ((($input =~ s/[^a-zA-Z0-9]/_/gr)) // '');  # line 5
$uppercase = (uc(__sh_str($sanitized)) // '');  # line 6
print "Input: '" . __sh_str(($input)) . "' -> Sanitized: '" . __sh_str(($sanitized)) . "' -> Uppercase: '" . __sh_str(($uppercase)) . "'\n";  # line 7
$? = 0 << 8;

exit $? >> 8;
