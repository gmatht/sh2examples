#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $RESULT;

$RESULT = do { my $__cap = ''; open my $__fh, '>', \$__cap or die; my $__old = select($__fh); do { my @__o; for my $__l (split(/\n/, 'test', -1)) { my @__f = split(' ', $__l); push @__o, @__f >= 1 ? $__f[1 - 1] : ''; } print join("\n", @__o), (@__o ? "\n" : ""); $? = 0 << 8; }; close $__fh; select($__old); $__cap =~ s/\n+\z//; $__cap };
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($RESULT)));  # line 5
$? = 0 << 8;

exit $? >> 8;
