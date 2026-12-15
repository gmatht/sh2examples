#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

if ((system('bash', '-c', q{'aa-exec' '--help' > '/dev/null' 2>&1}) == 0)) {
    print "aa-exec works\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}
say "exit: " . __sh_str((($? >> 8)));  # line 7
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
