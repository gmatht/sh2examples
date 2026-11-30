#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub g {  # line 28
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    open(my $__sh2_rfh0, '>&', \*STDERR) or die "Cannot dup stderr: $!\n";
    close(STDERR); open(STDERR, '>', "/dev/null") or die "Cannot write to /dev/null: $!\n";
    print "hi\n";
    $? = 0 << 8;
    open(STDERR, '>&', $__sh2_rfh0) or die "Cannot restore stderr: $!\n"; close($__sh2_rfh0);
}
sub f {  # line 29
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    g();
}
f();  # line 30

exit $? >> 8;
