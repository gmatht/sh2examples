#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', do { my $__t = $ENV{HOME}; $__t =~ s{/$}//; $__t });
