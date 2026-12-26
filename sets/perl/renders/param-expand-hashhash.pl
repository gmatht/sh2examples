#!/usr/bin/env perl
use strict;
use warnings;
my $cmd;

$cmd = "example";
system("exec", "echo", $cmd);
