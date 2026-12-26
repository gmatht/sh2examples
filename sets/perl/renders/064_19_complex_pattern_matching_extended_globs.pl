#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $file;

$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
open my $__fh, '>>', "\"a.txt\"";
close $__fh;
open my $__fh, '>>', "\"b.log\"";
close $__fh;
open my $__fh, '>>', "\"c.dat\"";
close $__fh;
open my $__fh, '>>', "\"x.yz\"";
close $__fh;
for my $__loop_file ("\x{1}SH2GLOB\x{1}*.txt", "\x{1}SH2GLOB\x{1}*.log", "\x{1}SH2GLOB\x{1}*.dat") {
    $file = $__loop_file;
    if (($file) =~ m{^(?:.*\.txt|.*\.log)$}) {
        say join(' ', "Text file: " . $file);
    } elsif (($file) =~ m{^(?:.*\.dat)$}) {
        say join(' ', "Data file: " . $file);
    } elsif (($file) =~ m{^(?:.*)$}) {
        say join(' ', "Other file: " . $file);
    }
}
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 1 construct(s) lowered to TODO markers
