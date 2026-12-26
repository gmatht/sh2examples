#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $basename;
my $p;

$p = "/opt/tool/git-tool";
$basename = do { my $__t = $p; $__t =~ s{^.*?[/\\\\]}//; $__t };
say join(' ', do { my $__t = $basename; $__t =~ s{^git-}//; $__t });
