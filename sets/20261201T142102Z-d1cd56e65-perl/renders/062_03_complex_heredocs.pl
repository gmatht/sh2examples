#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "Testing complex here-documents...\n";
$? = 0 << 8;
print('This is a test line
This is not a test line
This is another test line
');
$? = 0 << 8;
say "done: " . __sh_str((($? >> 8)));  # line 11
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
