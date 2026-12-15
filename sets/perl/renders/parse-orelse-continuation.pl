#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

chdir("/nonexistent/path") or do { warn "$0: line " . __LINE__ . ": cd: " . "/nonexistent/path" . ": $!\n"; print "fallback\n";
$? = 0 << 8; };
say "exit: " . __sh_str((($? >> 8)));  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
