#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $iface;
my $ip;
my $pretty_name;

# TODO(unsupported): capture body stmt
$pretty_name = qx{};
# TODO(unsupported): capture body stmt
for my $__loop_iface (qx{}) {
    $iface = $__loop_iface;
    if (($iface != "")) {
        # TODO(unsupported): capture body stmt
        $ip = qx{};
        printf("pretty_name=[%s]\n", $pretty_name);
        say join(' ', $ip);
    }
}
# 3 construct(s) lowered to TODO markers
