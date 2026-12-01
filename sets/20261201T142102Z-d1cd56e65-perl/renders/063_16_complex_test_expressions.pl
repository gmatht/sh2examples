#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $var;
my $file;
my $dir;

if ((((length(__sh_str(($var // ''))) && -f __sh_str(($file // ''))) || -d __sh_str(($dir // ''))) && length("$(wc -l <"))) {
    print "Complex test passed\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
