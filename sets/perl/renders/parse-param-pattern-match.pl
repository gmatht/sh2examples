#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $p;
my $basename;

$p = ("/opt/tool/git-tool" // '');  # line 3
$basename = (((__sh_str($p) =~ s{^.*[/\\]}{}r)) // '');  # line 4
say ((__sh_str($basename) =~ s{^git-}{}r));  # line 5
$? = 0 << 8;

exit $? >> 8;
