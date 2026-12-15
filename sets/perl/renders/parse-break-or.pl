#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__sh_loop_rc0 = 0;
while (1) {
    $? = 0 << 8;
    last;
    if (($? >> 8) != 0) {
        exit "1";
    }
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;
print("parsed OK\n");
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 5
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
