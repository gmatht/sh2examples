#!/usr/bin/env perl
use strict;
use warnings;
sub INFO {
    system("/bin/echo", "-e", "hello " . @ARGV);
}
INFO("test");
