#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
system("test", "foo", "=", "bar");
qx{'echo' 'a=b' | 'sed' 's/=/:/'};
say join(' ', "exit: " . (($? >> 8)));
