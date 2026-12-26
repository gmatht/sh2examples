#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Escape sequences ==");
say join(' ', "bell\x{7}");
say join(' ', "backspace\x{8}");
say join(' ', "formfeed\x{c}");
say join(' ', "newline\n");
say join(' ', "carriage\rreturn");
say join(' ', "tab\tseparated");
say join(' ', "vertical\x{b}tab");
# 1 construct(s) lowered to TODO markers
