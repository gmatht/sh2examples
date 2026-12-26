#!/usr/bin/env perl
use strict;
use warnings;
my @LIST;

(@LIST = ());
(push @LIST, "item1", "item2");
printf("%s=[%s]\n", "LIST", ((($ENV{LIST} // "") ne "") ? $ENV{LIST} : ""));
