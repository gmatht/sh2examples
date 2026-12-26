#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $j;
my $value;
my @options;
my %args;
my %options;

sub complex_function {
    # TODO(unsupported): local
    # TODO(unsupported): local
    $i = "0";
    while (system("let", "i < \${#args[\@]}")) {
        if (($args{"i"}) =~ m{^(?:--.*)$}) {
            # TODO(unsupported): local
            # TODO(unsupported): local
            $options{"\"\$key\""} = $value;
            {
                $i = ($i += 2);
            };
        } elsif (($args{"i"}) =~ m{^(?:-.*)$}) {
            # TODO(unsupported): local
            $j = "0";
            while (system("let", "j < \${#flags}")) {
                $options{"\"\${flags:j:1}\""} = "true";
                {
                    $j = ($j++);
                };
            }
            {
                $i = ($i++);
            };
        } elsif (($args{"i"}) =~ m{^(?:.*)$}) {
            last;
        }
    }
    return "Processed " . join(' ', scalar(@options)) . " options";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# 6 construct(s) lowered to TODO markers
