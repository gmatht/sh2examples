#!/usr/bin/env perl
use strict;
use warnings;
my $var;

{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = qx{'echo' 'UPPER: '\$(uc(\$var))};
        open(STDIN, "<", \$__hs) or die;
    system("tr", "[:upper:]", "[:lower:]");
        open(STDIN, "<&", $__sv0);
}
