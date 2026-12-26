#!/usr/bin/env perl
use strict;
use warnings;
my $result;

$result = qx{echo "test"};
printf("result=%s\n", ((($result // "") ne "") ? $result : "empty"));
