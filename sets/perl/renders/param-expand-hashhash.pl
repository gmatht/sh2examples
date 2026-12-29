#!/usr/bin/env perl
use strict;
use warnings;
my $cmd;
my $p;

$p = "/usr/local/bin/example";
$cmd = "example";
system("exec", "echo", $cmd);
