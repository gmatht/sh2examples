#!/usr/bin/env perl
use strict;
use warnings;
$ENV{X} = "test";
$? = 0;
(((system("echo", "--x=" . $ENV{X})) == 0) || ($ENV{X} = "0"));
