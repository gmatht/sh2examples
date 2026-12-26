#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $cmd;
my $file;

$cmd = qx{'grep' '-E' '^Exec(\\\\[[^]=]*])?=' \$(\$file)};
say join(' ', $cmd);
