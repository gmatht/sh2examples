#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $s;

$s = "abc:def:ghi";
say join(' ', "short-prefix=" . do { my $__t = $s; $__t =~ s{^.*:}//; $__t });
say join(' ', "long-prefix=" . do { my $__t = $s; $__t =~ s{^.*?:}//; $__t });
say join(' ', "short-suffix=" . do { my $__t = $s; $__t =~ s{:.*$}//; $__t });
say join(' ', "long-suffix=" . do { my $__t = $s; $__t =~ s{:.*?$}//; $__t });
