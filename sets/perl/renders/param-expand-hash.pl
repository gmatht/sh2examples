#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{MAXWAIT} = "20 10";
# TODO(unsupported): test shape ["${MAXWAIT%", "*}", "-gt", "${MAXWAIT#*", "}"]
if (0) {
    say join(' ', "compare done");
}
# 1 construct(s) lowered to TODO markers
