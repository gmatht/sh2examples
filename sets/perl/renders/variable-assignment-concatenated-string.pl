#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $dest_root;
my $emmccheck;

$dest_root = (__sh_str((($emmccheck // ''))) . "p3" // '');  # line 3
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($dest_root)));  # line 4
$? = 0 << 8;

exit $? >> 8;
