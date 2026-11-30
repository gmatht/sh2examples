#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $path;

$path = ("/usr/local/bin" // '');
say ((__sh_str($path) =~ s{/.*$}{}r));  # line 3
say ((__sh_str($path) =~ s{^.*?/}{}r));  # line 4
$? = 0 << 8;

exit $? >> 8;
