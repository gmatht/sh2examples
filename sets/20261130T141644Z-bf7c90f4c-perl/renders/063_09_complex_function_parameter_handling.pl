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
my $key;
my $value;
my %options;
my $i;
my $flags;
my $j;
my @args;
my %args;
my $options;
my $args;

sub complex_function {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my @args = (@__sh_args);
        my %options = ();
        my $i = ("0" // '');
    my $__sh_loop_rc0 = 0;
    while (($i < scalar(@args))) {
        $? = 0 << 8;
        if ((__sh_str($args[__sh_num($i)])) =~ /^(?:--.*)$/) {
            my $key = ((__sh_str($args[__sh_num($i)]) =~ s{^--}{}r));
                        my $value = ((defined($args[__sh_num($i+1)]) && length($args[__sh_num($i+1)])) ? $args[__sh_num($i+1)] : "true");
                        $options{$key} = (($value // '') // '');
            $i = (int($i+=2) // '');
        } elsif ((__sh_str($args[__sh_num($i)])) =~ /^(?:-.*)$/) {
            my $flags = ((__sh_str($args[__sh_num($i)]) =~ s{^-}{}r));
                        my $j = ("0" // '');
            while (($j < length(($flags // '')))) {
                $options{substr(($flags // ''), ($j // ''), 1)} = ("true" // '');
                (($j++));
            }
            $? = (((($i++)) != 0) ? 0 : 1) << 8;
        } else {
            $__sh_loop_rc0 = 0; last;
        }
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
    return "Processed " . __sh_str((join(' ', scalar(keys %options)))) . " options";
}
say complex_function("--flag1", "--option1=value1", "-abc");
$? = 0 << 8;

exit $? >> 8;
