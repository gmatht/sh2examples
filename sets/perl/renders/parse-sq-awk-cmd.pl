#!/usr/bin/env perl
use strict;
use warnings;
qx{'echo' \$(\$ENV\{HOME\}) | 'awk' '
\{
  if (\\\$1 ~ /test/) \{
    print "match"
  \} else \{
    print "no match"
  \}
\}
'};
