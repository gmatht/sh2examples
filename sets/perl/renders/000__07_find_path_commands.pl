#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $found_files;

$d = qx{'mktemp' '-d'};
mkdir("\$d . \"/sub\"") unless -d "\$d . \"/sub\"";
open my $__fh, '>>', "\$d . \"/a.sh\"";
close $__fh;
open my $__fh, '>>', "\$d . \"/b.sh\"";
close $__fh;
open my $__fh, '>>', "\$d . \"/sub/c.sh\"";
close $__fh;
open my $__fh, '>>', "\$d . \"/data.txt\"";
close $__fh;
# TODO(unsupported): capture body stmt
$found_files = qx{};
say join(' ', "Found shell scripts:");
say join(' ', $found_files);
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
