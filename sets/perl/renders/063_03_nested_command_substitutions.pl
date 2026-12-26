#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $output;

$output = qx{'echo' 'Result: '\$(qx\{'echo' 'Nested: '\\\$(qx\\\{'echo' 'Deep: '\\\\\\\$(qx\\\\\\\{'echo' 'Level 4'\\\\\\\})\\\})\})};
say join(' ', $output);
