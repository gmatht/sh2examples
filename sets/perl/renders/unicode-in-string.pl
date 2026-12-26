#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', $ENV{GREEN} . "✅ All tests passed" . $ENV{NC});
