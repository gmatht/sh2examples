#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Basic brace expansion ==");
say join(' ', "1", "2", "3", "4", "5");
say join(' ', "a", "b", "c");
say join(' ', "00", "02", "04");
say join(' ', "== Advanced brace expansion ==");
say join(' ', "a1", "a2", "a3", "b1", "b2", "b3", "c1", "c2", "c3");
say join(' ', "1", "3", "5", "7", "9");
say join(' ', "a", "d", "g", "j", "m", "p", "s", "v", "y");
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
say join(' ', "brace_expand: " . "1 2 3 4 5");
# 1 construct(s) lowered to TODO markers
