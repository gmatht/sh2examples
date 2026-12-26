#!/usr/bin/env perl
use strict;
use warnings;
my $HOME_Documents;

(((("~") eq ($ENV{HOME})) && ((system("echo", "1")) == 0)) || ((system("echo", "-")) == 0));
(((("~/Documents") eq ($ENV{HOME})) && ((system("echo", "2")) == 0)) || ((system("echo", "-")) == 0));
(((("~/Documents") eq ($HOME_Documents)) && ((system("echo", "3")) == 0)) || ((system("echo", "-")) == 0));
