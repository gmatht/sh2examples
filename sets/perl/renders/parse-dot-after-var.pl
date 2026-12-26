#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{DEST} = "/path/to/file";
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
if ((!do {
    system("command");
})) {
    say join(' ', "failed");
}
printf("%s=[%s]\n", "DEST", "/path/to/file");
# 3 construct(s) lowered to TODO markers
