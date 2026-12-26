#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "all=" . "abc,def,ghi");
say join(' ', "front=" . "XYZ:def:ghi");
say join(' ', "back=" . "abc:def:XYZ");
