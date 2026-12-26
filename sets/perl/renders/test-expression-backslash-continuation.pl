#!/usr/bin/env perl
use strict;
use warnings;
my $__sh2_tc0;

{
    $__sh2_tc0 = qx{'readlink' \$(\$ENV\{FILE\})};
    # TODO(unsupported): test shape ["\\(!", "-h", "\"$FILE\"", "-a", "-d", "\"$FILE\"", "\\)", "-o", "\\(", "-h", "\"$FILE\"", "-a", "\"${__sh2_tc0}\"", "=\"target\"\\)"]
    0;
};
printf("parsed OK\n", );
# 1 construct(s) lowered to TODO markers
