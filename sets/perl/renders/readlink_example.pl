#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $target;
my $target2;

$target = qx{'readlink' '-f' '/usr/bin/vi'};
say join(' ', "vi resolves to: " . $target);
$target2 = qx{'readlink' '-f' '/usr/bin/python3'};
say join(' ', "python3 resolves to: " . $target2);
