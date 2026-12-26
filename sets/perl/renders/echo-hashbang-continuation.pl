#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/echo_hashbang_continuation_output.sh") or die;
    say join(' ', "#!/bin/sh\nexec '" . qx{'echo' 'test'} . "' --flag \"\$\@\"");
        open(STDOUT, ">&", $__sv1);
}
