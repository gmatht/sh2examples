#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;

# TODO(unsupported): set options
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
open my $__fh, '>>', "\"a.sh\"";
close $__fh;
open my $__fh, '>>', "\"b.sh\"";
close $__fh;
open my $__fh, '>>', "\".sh\"";
close $__fh;
say join(' ', "Testing ls * .sh:");
system("ls", "\x{1}SH2GLOB\x{1}*", ".sh");
say join(' ', "exit: " . (($? >> 8)));
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
