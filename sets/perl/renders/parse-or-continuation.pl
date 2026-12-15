#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub die {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    system('bash', '-c', 'echo "${*}" 1>&2');
    exit "1";
}
chdir("/tmp") or do { warn "$0: line " . __LINE__ . ": cd: " . "/tmp" . ": $!\n"; main::die("Could not cd"); };

exit $? >> 8;
