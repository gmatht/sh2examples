#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $p;
my $result;

$p = "/home/user/script";
$result = qx{'echo' \$(join(' ', split(' ', do \{ my \$__t = \$p; \$__t =~ s\{^/\}//; \$__t \})))};
say join(' ', $result);
