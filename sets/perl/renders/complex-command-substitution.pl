#!/usr/bin/env perl
use strict;
use warnings;
my $d;
my $result;

$d = qx{'mktemp' '-d'};
# TODO(unsupported): capture body stmt
qx{'printf' 'hi' | };
# TODO(unsupported): capture body stmt
qx{'printf' 'there' | };
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
$result = qx{};
printf("result=%s\n", $result);
# TODO(unsupported): rm -r
unlink "\$d";
# 5 construct(s) lowered to TODO markers
