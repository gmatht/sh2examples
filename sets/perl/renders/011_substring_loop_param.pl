#!/usr/bin/env perl
use strict;
use warnings;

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
my $s;
my $i;
my $len;
my $ch;

sub print_chars {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    $s = ($__sh_args[0] // '');
    $i = ("0" // '');
    $len = ($__sh_args[1] // '');
    my $__sh_loop_rc0 = 0;
    while (int(__sh_num($i)) < int(__sh_num($len))) {
        $ch = (substr($s, $i, 1) // '');
        print($ch);
        $? = 0 << 8;
        $i = (int((__sh_num(__sh_num($i)) + __sh_num(1))) // '');
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
    print "\n";
    $? = 0 << 8;
}
print_chars("HELLOWORLD", "10");

exit $? >> 8;
