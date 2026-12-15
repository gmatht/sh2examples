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
my $first_number;
my $second_number;
my $operation;
my $input_string;
my $search_pattern;
my $replacement;
my $array_name;
my $index;
my $new_value;

sub test_math {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $first_number = $__sh_args[0];
        my $second_number = $__sh_args[1];
        my $operation = $__sh_args[2];
        $? = 0 << 8;
    if ((__sh_str(($operation // ''))) =~ /^(?:add)$/) {
        return int((__sh_num(__sh_num(($first_number // ''))) + __sh_num(__sh_num(($second_number // '')))));
    } elsif ((__sh_str(($operation // ''))) =~ /^(?:subtract)$/) {
        return int((__sh_num(__sh_num(($first_number // ''))) - __sh_num(__sh_num(($second_number // '')))));
    } elsif ((__sh_str(($operation // ''))) =~ /^(?:multiply)$/) {
        return int((__sh_num(__sh_num(($first_number // ''))) * __sh_num(__sh_num(($second_number // '')))));
    } else {
        return "Unknown operation: " . __sh_str((($operation // '')));
    }
}
sub test_strings {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $input_string = $__sh_args[0];
        my $search_pattern = $__sh_args[1];
        my $replacement = $__sh_args[2];
        $? = 0 << 8;
    if ((__sh_str(($search_pattern // ''))) =~ /^(?:start)$/) {
        return "Replacing start of: " . __sh_str((($input_string // ''))) . " with: " . __sh_str((($replacement // '')));
    } elsif ((__sh_str(($search_pattern // ''))) =~ /^(?:end)$/) {
        return "Replacing end of: " . __sh_str((($input_string // ''))) . " with: " . __sh_str((($replacement // '')));
    } elsif ((__sh_str(($search_pattern // ''))) =~ /^(?:middle)$/) {
        return "Replacing middle of: " . __sh_str((($input_string // ''))) . " with: " . __sh_str((($replacement // '')));
    } else {
        return "Unknown pattern: " . __sh_str((($search_pattern // ''))) . " for string: " . __sh_str((($input_string // '')));
    }
}
sub test_arrays {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $array_name = $__sh_args[0];
        my $index = $__sh_args[1];
        my $new_value = $__sh_args[2];
        $? = 0 << 8;
    if ((__sh_str(($index // ''))) =~ /^(?:first)$/) {
        return "Setting first element of " . __sh_str((($array_name // ''))) . " to " . __sh_str((($new_value // '')));
    } elsif ((__sh_str(($index // ''))) =~ /^(?:last)$/) {
        return "Setting last element of " . __sh_str((($array_name // ''))) . " to " . __sh_str((($new_value // '')));
    } else {
        return "Setting element " . __sh_str((($index // ''))) . " of " . __sh_str((($array_name // ''))) . " to " . __sh_str((($new_value // '')));
    }
}
say test_math("10", "5", "add");
say test_math("10", "5", "multiply");
say test_strings("hello world", "start", "hi");
say test_strings("hello world", "end", "bye");
say test_arrays("my_array", "first", "new_value");
say test_arrays("my_array", "last", "final_value");
$? = 0 << 8;

exit $? >> 8;
