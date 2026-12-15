#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my @LIST;

@LIST = ();  # line 2
push @LIST, ("item1", "item2");
print("LIST" . "=[" . __sh_str((((defined($LIST[0]) && length($LIST[0])) ? $LIST[0] : q{}))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
