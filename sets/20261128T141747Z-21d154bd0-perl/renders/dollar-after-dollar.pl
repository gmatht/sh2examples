#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

say join(' ', grep { defined($_) && length($_) } split(/\s+/, ($? >> 8)));  # line 4
say join(' ', @__sh_args);  # line 5
$? = 0 << 8;
say join(' ', @__sh_args);  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
