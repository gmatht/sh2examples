#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $n;

$n = ("5" // '');  # line 4
if (($n == 5)) {
    print "equal\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}
print("n" . "=[" . __sh_str(($n)) . "]\n");
$? = 0 << 8;

exit $? >> 8;
