#!/usr/bin/env perl
use strict;
use warnings;
qx{'echo' | 'perl' '-e' '
for (my \\\$i=0; \\\$i<10; \\\$i++) \{
  print "ok\\\\n";
\}
'};
