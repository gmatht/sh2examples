#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
qx{'echo' | 'awk' '
BEGIN \{
  while (getline < "/dev/null") \{
    print "loop"
  \}
\}
'};
say join(' ', "status: " . "ok");
