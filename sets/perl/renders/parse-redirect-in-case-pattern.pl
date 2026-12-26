#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__sh2_casepat_0;
my $counter;
my %words;

sub _docker_to_extglob {
    return $_[0];
}
# TODO(unsupported): call fnValue
$__sh2_casepat_0 = 0;
if (($words{$counter}) =~ m{^(?:\$__sh2_casepat_0)$}) {
    say join(' ', "match");
}
# 1 construct(s) lowered to TODO markers
