#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
system("grep", "-w", "#kernel.printk", "/etc/sysctl.conf");
say join(' ', "exit: " . (($? >> 8)));
