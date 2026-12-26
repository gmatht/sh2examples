#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== ANSI-C quoting ==");
say join(' ', "line1\nline2\tTabbed");
say join(' ', "== Escape sequences ==");
say join(' ', "bell\x{7}");
say join(' ', "backspace\x{8}");
say join(' ', "formfeed\x{c}");
say join(' ', "newline\n");
say join(' ', "carriage\rreturn");
say join(' ', "tab\tseparated");
say join(' ', "vertical\x{b}tab");
say join(' ', "== Unicode and hex ==");
say join(' ', "Hello");
say join(' ', "Hello");
say join(' ', "== Practical examples ==");
printf("%-10s %-10s %s\n", "Name", "Age", "City");
printf("%-10s %-10s %s\n", "John", "25", "NYC");
printf("%-10s %-10s %s\n", "Jane", "30", "LA");
# 1 construct(s) lowered to TODO markers
