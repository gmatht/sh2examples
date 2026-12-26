#!/usr/bin/env perl
use strict;
use warnings;
(((system("cd", qx{'dirname' \$(\$0)} . "/../..")) == 0) || ((system("die", "Could not cd")) == 0));
printf("parsed OK\n", );
