#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{V1} = qx{};
if ((!($ENV{V1} != ""))) {
    if ((-f ("/etc/lsb-release"))) {
        if (($ENV{DISTRIB_ID}) =~ m{^(?:Ubuntu)$}) {
            # TODO(unsupported): capture body stmt
            $ENV{V2} = qx{};
        }
    }
}
say join(' ', $ENV{V1} . " " . $ENV{V2});
# 2 construct(s) lowered to TODO markers
