#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my %matrix;
my $x;
my $y;
my $z;
my @array;
my $index;
my @prefix;
my $matrix;
my $array;

%matrix = ();  # line 4
$? = 0 << 8;
$matrix{'0,0'} = (int((__sh_num((__sh_num(__sh_num(($x // ''))) + __sh_num(__sh_num(($y // ''))))) * __sh_num(__sh_num(($z // ''))))) // '');  # line 5
$matrix{'1,1'} = ($array[__sh_num(($index // ''))] // '');  # line 6
$matrix{'2,2'} = (@prefix // '');  # line 7
$matrix{'3,3'} = (scalar(@array) // '');  # line 8
print "Matrix assignments completed\n";
$? = 0 << 8;

exit $? >> 8;
