#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $array_name;
my $first_number;
my $index;
my $input_string;
my $new_value;
my $operation;
my $replacement;
my $search_pattern;
my $second_number;

sub test_math {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    if (($operation) =~ m{^(?:"add")$}) {
        return ($first_number + $second_number);
    } elsif (($operation) =~ m{^(?:"subtract")$}) {
        return ($first_number - $second_number);
    } elsif (($operation) =~ m{^(?:"multiply")$}) {
        return ($first_number * $second_number);
    } elsif (($operation) =~ m{^(?:.*)$}) {
        return "Unknown operation: " . $operation;
    }
}
sub test_strings {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    if (($search_pattern) =~ m{^(?:"start")$}) {
        return "Replacing start of: " . $input_string . " with: " . $replacement;
    } elsif (($search_pattern) =~ m{^(?:"end")$}) {
        return "Replacing end of: " . $input_string . " with: " . $replacement;
    } elsif (($search_pattern) =~ m{^(?:"middle")$}) {
        return "Replacing middle of: " . $input_string . " with: " . $replacement;
    } elsif (($search_pattern) =~ m{^(?:.*)$}) {
        return "Unknown pattern: " . $search_pattern . " for string: " . $input_string;
    }
}
sub test_arrays {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    if (($index) =~ m{^(?:"first")$}) {
        return "Setting first element of " . $array_name . " to " . $new_value;
    } elsif (($index) =~ m{^(?:"last")$}) {
        return "Setting last element of " . $array_name . " to " . $new_value;
    } elsif (($index) =~ m{^(?:.*)$}) {
        return "Setting element " . $index . " of " . $array_name . " to " . $new_value;
    }
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# 15 construct(s) lowered to TODO markers
