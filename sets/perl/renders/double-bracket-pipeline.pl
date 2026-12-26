#!/usr/bin/env perl
use strict;
use warnings;
my $f;

$f = qx{'mktemp'};
((($f != "") && (-f ($f))) && ((system("echo", "File exists")) == 0));
unlink "\$f";
