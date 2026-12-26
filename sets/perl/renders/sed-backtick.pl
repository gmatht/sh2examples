#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{RESULT} = qx{'sed' '-n' '1p' 'somefile'};
say join(' ', $ENV{RESULT});
