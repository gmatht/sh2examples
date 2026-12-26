#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $dead;

unlink "\"/tmp/dead-store-elim-probe\"";
$dead = qx{'python3' '-c' 'open("/tmp/dead-store-elim-probe", "w").write("side-effect\\\\\\\\n")'};
if ((-e ("/tmp/dead-store-elim-probe"))) {
    say join(' ', "side-effect");
}
unlink "\"/tmp/dead-store-elim-probe\"";
