#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $s;

$s = ("abc:def:ghi" // '');  # line 3
say "short-prefix=" . __sh_str((((__sh_str($s) =~ s{^.*?:}{}r))));  # line 4
say "long-prefix=" . __sh_str((((__sh_str($s) =~ s{^.*:}{}r))));  # line 5
say "short-suffix=" . __sh_str((((__sh_str($s) =~ s{:[^:]*$}{}r))));  # line 6
say "long-suffix=" . __sh_str((((__sh_str($s) =~ s{:.*$}{}r))));  # line 7
$? = 0 << 8;

exit $? >> 8;
