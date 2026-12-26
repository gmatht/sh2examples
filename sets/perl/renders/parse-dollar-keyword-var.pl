#!/usr/bin/env perl
use strict;
use warnings;
my $prog;

$prog = "dkms";
(((system("test", "-f", join(' ', split(' ', "/usr/sbin/dkms")))) == 0) || ((system("exit", "0")) == 0));
printf("%s=[%s]\n", "prog", $prog);
