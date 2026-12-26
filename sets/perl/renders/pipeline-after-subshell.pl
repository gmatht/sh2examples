#!/usr/bin/env perl
use strict;
use warnings;
my $d;

$d = qx{'mktemp' '-d'};
mkdir("\$d . \"/a\"") unless -d "\$d . \"/a\"";
(((system("cd", $d . "/a")) == 0) || ((system("exit", "1")) == 0));
chdir("..") or die "cd: $!\n";
# TODO(unsupported): capture body stmt
printf("parent contains a: %s\n", qx{});
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
