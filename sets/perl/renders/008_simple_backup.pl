#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;

say join(' ', "Hello, World!");
$d = qx{'mktemp' '-d'};
mkdir("\$d . \"/sub1\"") unless -d "\$d . \"/sub1\"";
mkdir("\$d . \"/sub2\"") unless -d "\$d . \"/sub2\"";
open my $__fh, '>>', "\$d . \"/a.txt\"";
close $__fh;
open my $__fh, '>>', "\$d . \"/b.txt\"";
close $__fh;
chdir($d) or die "cd: $!\n";
# TODO(unsupported): pipeline stmt
# TODO(unsupported): capture body stmt
say join(' ', qx{});
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 3 construct(s) lowered to TODO markers
