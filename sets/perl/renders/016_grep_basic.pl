#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $matched;

(((system("grep", "pattern", "/dev/null")) == 0) || ((system("echo", "No matches found")) == 0));
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  grep_exit: " . (($? >> 8)));
say join(' ', "  match_count: " . $matched);
# 6 construct(s) lowered to TODO markers
