#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:start)$}) {
    say join(' ', "Starting...");
    if (($ARGV[1]) =~ m{^(?:fast)$}) {
        say join(' ', "Fast start");
    } elsif (($ARGV[1]) =~ m{^(?:slow)$}) {
        say join(' ', "Slow start");
    }
} elsif (($ARGV[0]) =~ m{^(?:stop)$}) {
    say join(' ', "Stopping...");
} elsif (($ARGV[0]) =~ m{^(?:restart)$}) {
    say join(' ', "Restarting...");
    if (($ARGV[1]) =~ m{^(?:soft)$}) {
        say join(' ', "Soft restart");
    } elsif (($ARGV[1]) =~ m{^(?:hard)$}) {
        say join(' ', "Hard restart");
    }
}
