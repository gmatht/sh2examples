#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $param1;
my $param2;
my $param3;
my $result;

sub complex_function {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $param1 = $__sh_args[0];
        my $param2 = ((defined($__sh_args[1]) && length($__sh_args[1])) ? $__sh_args[1] : "default");
        my $param3 = (($__sh_args[2] =~ s/"/\\"/gr));
        say "Param1: " . __sh_str((($param1 // '')));
    $? = 0 << 8;
    say "Param2: " . __sh_str((($param2 // '')));
    $? = 0 << 8;
    say "Param3: " . __sh_str((($param3 // '')));
    $? = 0 << 8;
    my $result = join(' ', split(/\s+/, do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n"; do { my $__x = $param1; $__x =~ s{old}{new}g; print STDOUT $__x, "\n"; }; $? = 0 << 8;;; } $__cap =~ s/\n+\z//; $__cap }));
    $? = 0 << 8;
    say "Result: " . __sh_str((($result // '')));
    $? = 0 << 8;
}
complex_function("test\"quote", "second_param", "third\"param");

exit $? >> 8;
