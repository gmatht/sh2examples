#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;

say join(' ', "Testing simple pipeline...");
$d = qx{'mktemp' '-d'};
mkdir("\$d . \"/dir1\"") unless -d "\$d . \"/dir1\"";
mkdir("\$d . \"/dir2\"") unless -d "\$d . \"/dir2\"";
mkdir("\$d . \"/dir3\"") unless -d "\$d . \"/dir3\"";
open my $__fh, '>>', "\$d . \"/file1\"";
close $__fh;
open my $__fh, '>>', "\$d . \"/file2\"";
close $__fh;
chdir($d) or die "cd: $!\n";
qx{'ls' '-l' | 'grep' '^d' | 'head' '-5'};
say join(' ', "exit: " . (($? >> 8)));
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 1 construct(s) lowered to TODO markers
