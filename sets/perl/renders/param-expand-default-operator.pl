#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $BASH_VERSION;

$ENV{BASH_VERSION} //= do { my $v = `bash -c 'echo \$BASH_VERSION'`; chomp $v; $v };

our $CHILD_ERROR = 0;

$CHILD_ERROR = (length((defined($ENV{ZSH_VERSION}) ? $ENV{ZSH_VERSION} : q{}))) ? 0 : 1;
if (length((defined($ENV{ZSH_VERSION}) ? $ENV{ZSH_VERSION} : q{}))) {
    print "zsh\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} elsif (length((defined($ENV{BASH_VERSION}) ? $ENV{BASH_VERSION} : q{}))) {
    print "bash\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
