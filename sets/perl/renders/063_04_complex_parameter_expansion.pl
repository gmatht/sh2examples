#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $array___index__;
my $var;
my %prefix_;

say join(' ', ((($var // "") ne "") ? $var : "\${default:-\${fallback:-computed}}"));
say join(' ', ((($array___index__ // "") ne "") ? $array___index__ : "\${default[\@]:0:2}"));
say join(' ', join(' ', keys %prefix_));
