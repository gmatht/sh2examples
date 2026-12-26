#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $name;

printf("%s %d\n", "hi", "42");
printf("%b", "a\\tb\\n");
printf("-v", "name", "%s-%s", "foo", "bar");
say join(' ', "name=" . $name);
