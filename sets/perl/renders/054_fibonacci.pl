#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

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

my $a;
my $b;
my $i;
my $temp;

print "=== Fibonacci Sequence (first 20 numbers) ===\n";
$? = 0 << 8;
$a = ("0" // '');  # line 9
$b = ("1" // '');  # line 10
print "Fibonacci numbers:\n";
$? = 0 << 8;
print(__sh_str(($a)) . " " . __sh_str(($b)) . " ");  # line 13
$? = 0 << 8;
my $__sh_loop_rc0 = 0;
for my $__i (("3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20")) {
    $i = $__i;
    $temp = (int((__sh_num(__sh_num($a)) + __sh_num(__sh_num($b)))) // '');
    print(__sh_str((($temp // ''))) . " ");
    $? = 0 << 8;
    $a = ($b // '');
    $b = (($temp // '') // '');
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;
print "\n";
$? = 0 << 8;
print "Done!\n";
$? = 0 << 8;

exit $? >> 8;
