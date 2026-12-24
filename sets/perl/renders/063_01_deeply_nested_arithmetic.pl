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
my $c;
my $d;
my $e;
my $f;
my $g;
my $h;
my $i;
my $j;
my $k;
my $l;
my $m;
my $n;
my $result;

$a = ("10" // '');  # line 4
$b = ("3" // '');
$c = ("8" // '');
$d = ("2" // '');
$e = ("7" // '');
$f = ("2" // '');
$g = ("2" // '');
$h = ("3" // '');
$i = ("4" // '');
$j = ("1" // '');
$k = ("6" // '');
$l = ("3" // '');
$m = ("5" // '');
$n = ("2" // '');
$result = (int(((0+(__sh_num((__sh_num((do { my $__d = __sh_num((do { my $__d = __sh_num(__sh_num($f)); eval { my $__a = int((__sh_num(__sh_num($e)))); my $__m = $__a % ($__d); $__m -= $__d if $__m != 0 && (($__m < 0) != ($__a < 0)); $__m } // '' })); eval { int((__sh_num((__sh_num((__sh_num(__sh_num($a)) + __sh_num(__sh_num($b)))) * __sh_num((__sh_num(__sh_num($c)) - __sh_num(__sh_num($d))))))) / ($__d)) } // '' })) + __sh_num(((__sh_num($g)) ** (__sh_num($h)))))) - __sh_num(((0+__sh_num($i)) << (0+__sh_num($j)))))) | (0+((0+((0+__sh_num($k)) & (0+__sh_num($l)))) ^ (0+((0+__sh_num($m)) | (0+__sh_num($n)))))))) // '');  # line 5
say "Deeply nested arithmetic result: " . __sh_str(($result));  # line 6
$? = 0 << 8;

exit $? >> 8;
