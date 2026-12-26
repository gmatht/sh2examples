#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $count;
my $d;
my $files;

$d = qx{'mktemp' '-d'};
# TODO(unsupported): capture body stmt
$files = qx{};
say join(' ', "Files: " . $files);
# TODO(unsupported): capture body stmt
$count = qx{};
say join(' ', "Words: " . $count);
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
say join(' ', "done");
# 3 construct(s) lowered to TODO markers
