#!/usr/bin/env perl
use strict;
use warnings;
my $conffile;
my $pkg;
my $x;

$pkg = "dummy";
$conffile = "test";
# TODO(unsupported): capture body stmt
$x = qx{};
printf("result=[%s]\n", $x);
printf("%s=[%s]\n", "pkg", "dummy");
printf("%s=[%s]\n", "conffile", "test");
# 1 construct(s) lowered to TODO markers
