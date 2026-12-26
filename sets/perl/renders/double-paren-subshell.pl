#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $result;

$d = qx{'mktemp' '-d'};
# TODO(unsupported): capture body stmt
qx{'printf' 'hi' | };
# TODO(unsupported): capture body stmt
qx{'printf' 'there' | };
# TODO(unsupported): capture body stmt
$result = qx{};
say join(' ', $result);
# TODO(unsupported): rm -r
unlink "\$d";
# 4 construct(s) lowered to TODO markers
