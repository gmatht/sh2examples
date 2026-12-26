#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $maybe;

# TODO(unsupported): set options
say join(' ', "== Case modification in parameter expansion ==");
say join(' ', "WORLD");
say join(' ', "world");
say join(' ', "World");
say join(' ', "== Advanced parameter expansion ==");
say join(' ', "013_param_expansion_file.txt");
say join(' ', "/tmp");
say join(' ', "aXXa");
say join(' ', "== More parameter expansion ==");
say join(' ', " world");
say join(' ', "hello ");
say join(' ', "hell0 w0rld");
say join(' ', "== Default values ==");
# TODO(unsupported): builtin unset
say join(' ', ((($maybe // "") ne "") ? $maybe : "default"));
say join(' ', ((($maybe // "") ne "") ? $maybe : ($maybe = "default")));
say join(' ', ((($maybe // "") ne "") ? $maybe : die "error"));
# 2 construct(s) lowered to TODO markers
