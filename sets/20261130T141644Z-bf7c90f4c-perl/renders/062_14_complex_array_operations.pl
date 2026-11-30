#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my @array;
my $array;

print "Testing complex array operations...\n";
$? = 0 << 8;
@array = ("item1", "item2", "item3");
push @array, ("item4");
say "Array: " . __sh_str((join(' ', @array)));  # line 7
say "Length: " . __sh_str((join(' ', scalar(@array))));
say "First item: " . __sh_str(($array[0]));  # line 9
$? = 0 << 8;

exit $? >> 8;
