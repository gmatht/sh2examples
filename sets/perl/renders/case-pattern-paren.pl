#!/usr/bin/env perl
use strict;
use warnings;
my $arch;
my $cpu;

$arch = "x86_64";
if (($arch) =~ m{^(?:i.*86|x86_64)$}) {
    $cpu = "pc";
} elsif (($arch) =~ m{^(?:.*)$}) {
    $cpu = "unknown";
}
printf("%s=[%s]\n", "cpu", $cpu);
$arch = "arm64";
if (($arch) =~ m{^(?:i.*86|x86_64)$}) {
    $cpu = "pc";
} elsif (($arch) =~ m{^(?:.*)$}) {
    $cpu = "unknown";
}
printf("unknown: %s=[%s]\n", "cpu", $cpu);
