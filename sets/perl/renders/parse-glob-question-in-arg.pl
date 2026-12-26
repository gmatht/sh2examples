#!/usr/bin/env perl
use strict;
use warnings;
my $f;

$f = "/var/lib/foo";
if ((-d ("/var/lib/foo"))) {
    unlink "\"/var/lib/foo\" . \"/??\\\\:??\\\\:??\"";
}
printf("%s=[%s]\n", "f", "/var/lib/foo");
