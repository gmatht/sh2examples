#!/usr/bin/env perl
use strict;
use warnings;
qx{'echo' 'abc:def:ghi' | 'cut' '-d' ':' '-f' '1'};
qx{'echo' 'abc:def:ghi' | 'cut' '-d' ':' '-f' '2-3'};
