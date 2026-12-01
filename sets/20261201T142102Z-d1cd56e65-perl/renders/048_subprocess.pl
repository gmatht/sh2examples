#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

my $main_exit_code = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our $__sh2_last_bg = '';

$| = 1;  # line 1
my $__sh2_bg0 = fork();
$__sh2_last_bg = $__sh2_bg0;
if (defined $__sh2_bg0 && $__sh2_bg0 == 0) {
    {
        local %ENV = %ENV;
        sleep("1");
        print "a\n";
        $? = 0 << 8;
        $? = 0 << 8;
    }
    exit $main_exit_code;
}
print "b\n";  # line 2
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 3
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
