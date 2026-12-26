#!/usr/bin/env perl
use strict;
use warnings;
exit join(' ', split(' ', (($? >> 8))));
printf("parsed OK\n", );
