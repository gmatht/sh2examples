#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $file;

if ((-f __sh_str(($file // '')) && -r __sh_str(($file // '')))) {  # line 3
    print "readable\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
