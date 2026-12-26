#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $file1;
my $file2;
my $result;

$d = qx{'mktemp' '-d'};
# TODO(unsupported): capture body stmt
qx{'printf' 'hi' | };
# TODO(unsupported): capture body stmt
qx{'printf' 'there' | };
$file1 = $d . "/f1";
$file2 = $d . "/f2";
# TODO(unsupported): capture body stmt
$result = qx{};
say join(' ', $result);
# TODO(unsupported): rm -r
unlink "\$d";
# 4 construct(s) lowered to TODO markers
