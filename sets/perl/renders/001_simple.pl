#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $i;

print "Hello, World!\n";
$? = 0 << 8;
if (-f 'test.txt') {
    print "File exists\n";
    $? = 0 << 8;
} else {
    }
my $__sh_loop_rc0 = 0;
for my $__i (("1", "2", "3", "4", "5")) {
    $i = $__i;
    say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($i)));
    $? = 0 << 8;
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;

exit $? >> 8;
