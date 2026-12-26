#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $subcommands;

if ((qx{'__docker_to_extglob' \$(\$subcommands)}) =~ m{^(?:foo)$}) {
    say join(' ', "bar");
}
