#!/usr/bin/env perl
use strict;
use warnings;
# TODO(unsupported): capture body stmt
qx{'yes' 'Line:LINE' | 'head' '-n' '100' | };
# 1 construct(s) lowered to TODO markers
