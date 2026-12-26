#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $current_date;
my $current_dir;

say join(' ', "=== Basic Command Substitution ===");
say join(' ', "Current date: " . qx{'date' '+%Y'});
say join(' ', "Current directory: " . qx{'basename' \$(qx\{'pwd'\})});
$current_date = qx{'date' '+%Y%m'};
$current_dir = qx{'basename' \$(qx\{'pwd'\})};
say join(' ', "Stored date: " . $current_date);
say join(' ', "Stored directory: " . $current_dir);
say join(' ', "=== Basic Command Substitution Complete ===");
