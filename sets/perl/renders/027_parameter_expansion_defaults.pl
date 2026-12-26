#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $maybe;

# TODO(unsupported): set options
say join(' ', "== Default values ==");
# TODO(unsupported): builtin unset
say join(' ', ((($maybe // "") ne "") ? $maybe : "default"));
say join(' ', ((($maybe // "") ne "") ? $maybe : ($maybe = "default")));
say join(' ', ((($maybe // "") ne "") ? $maybe : die "error"));
# 2 construct(s) lowered to TODO markers
