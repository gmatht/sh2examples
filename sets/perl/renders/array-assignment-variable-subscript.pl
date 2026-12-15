#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my @FilesystemOptions;
my $FilesystemOptions;

@FilesystemOptions = ("a", "b", "c");  # line 2
say $FilesystemOptions[__sh_num((2*1)-1)];
$? = 0 << 8;

exit $? >> 8;
