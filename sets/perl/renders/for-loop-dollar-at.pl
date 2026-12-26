#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $arg;

$ENV{X_SET} = "0";
for my $__loop_arg (@ARGV) {
    $arg = $__loop_arg;
    if (qx{'echo' \$(\$arg) | 'grep' '-q' '-e' '^-[a-zA-Z0-9]*x'}) {
        $ENV{X_SET} = "1";
    }
}
say join(' ', $ENV{X_SET});
