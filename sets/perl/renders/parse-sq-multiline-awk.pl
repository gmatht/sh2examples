#!/usr/bin/env perl
use strict;
use warnings;
qx{'echo' 'data' | 'awk' '
BEGIN \{ count = 0 \}
\{
  if (\\\$1 ~ /test/) \{
    count++
  \} else \{
    print \\\$0
  \}
\}
END \{ print count \}
'};
