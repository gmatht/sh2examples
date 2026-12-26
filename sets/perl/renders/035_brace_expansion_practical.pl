#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Practical examples ==");
open my $__fh, '>>', "\"file_001.txt\"";
close $__fh;
open my $__fh, '>>', "\"file_002.txt\"";
close $__fh;
open my $__fh, '>>', "\"file_003.txt\"";
close $__fh;
open my $__fh, '>>', "\"file_004.txt\"";
close $__fh;
open my $__fh, '>>', "\"file_005.txt\"";
close $__fh;
system("ls", "\x{1}SH2GLOB\x{1}file_*.txt");
unlink "\"\\x{1}SH2GLOB\\x{1}file_*.txt\"";
say join(' ', "done: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
