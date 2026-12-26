#!/usr/bin/env perl
use strict;
use warnings;
# TODO(unsupported): capture body stmt
qx{ | 'grep' '-v' '^#' | 'sed' 's/^/  /'};
# 1 construct(s) lowered to TODO markers
