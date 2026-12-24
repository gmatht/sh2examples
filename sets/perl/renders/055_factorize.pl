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

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $n;
my $factors;
my $divisor;

print "=== Number Factorization Examples ===\n";
$? = 0 << 8;
sub factorize {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $n = $__sh_args[0];
        my $divisor = ("2" // '');
    my $factors = "";
        print("Factors of " . __sh_str(($n)) . ": ");
    $? = 0 << 8;
    my $__sh_loop_rc0 = 0;
    while (int(__sh_num($n)) > int(1)) {
        while ((do { my $__a = (do { my $__d = __sh_num(__sh_num($divisor)); eval { my $__a = int((__sh_num(__sh_num($n)))); my $__m = $__a % ($__d); $__m -= $__d if $__m != 0 && (($__m < 0) != ($__a < 0)); $__m } // '' }); (defined($__a) && length($__a)) ? int($__a) : undef }) == int(0)) {
            if (!($factors ne "")) {
                $factors = ($divisor // '');
            } else {
                $factors = (__sh_str(($factors)) . " * " . __sh_str(($divisor)) // '');
            }
            $n = ((do { my $__a = (do { my $__d = __sh_num(__sh_num($divisor)); eval { int((__sh_num(__sh_num($n))) / ($__d)) } // '' }); (defined($__a) && length($__a)) ? int($__a) : undef }) // '');
        }
        $divisor = (int((__sh_num(__sh_num($divisor)) + __sh_num(1))) // '');
        if (int((__sh_num(__sh_num($divisor)) * __sh_num(__sh_num($divisor)))) > int(__sh_num($n))) {
            if (int(__sh_num($n)) > int(1)) {
                if (!($factors ne "")) {
                    $factors = ($n // '');
                } else {
                    $factors = (__sh_str(($factors)) . " * " . __sh_str(($n)) // '');
                }
            } else {
                $? = 0 << 8;
            }
            $__sh_loop_rc0 = 0; last;
        } else {
            $? = 0 << 8;
        }
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
    say $factors;
    $? = 0 << 8;
}
factorize("12");  # line 44
factorize("28");  # line 45
factorize("100");  # line 46
factorize("12345");  # line 47
print "Factorization complete!\n";
$? = 0 << 8;

exit $? >> 8;
