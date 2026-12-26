#!/usr/bin/env perl
use strict;
use warnings;
my $arch;
my $basic_machine;
my $cpu;

if (($arch) =~ m{^(?:i.*86|x86_64)$}) {
    $cpu = $basic_machine;
}
printf("%s=[%s]\n", "cpu", $cpu);
