#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__sh_cap; do { $__sh_cap = (do { require File::Basename; File::Basename::basename(do { my $__sh_cap; $__sh_cap = (require Cwd, Cwd::getcwd()); $? = 0 << 8; $__sh_cap }) }); $? = 0 << 8; }; print $__sh_cap, "\n" if defined $__sh_cap;  # line 1
say "exit: " . __sh_str((($? >> 8)));  # line 3
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
