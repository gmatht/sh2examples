#!/usr/bin/env perl
use strict;
use warnings;
# TODO(unsupported): builtin eval
# TODO(unsupported): capture body stmt
qx{ | 'head' '-1'};
printf("doselect definition parsed OK\n", );
# 2 construct(s) lowered to TODO markers
