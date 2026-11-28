#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub proxy {  # line 2
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    if ((length($ENV{DEFAULT_PROXY}) && !length($ENV{SHELLPROXY_URL}))) {
        $ENV{SHELLPROXY_URL} = $ENV{DEFAULT_PROXY};
    } else {
        $? = 0 << 8;
    }
}
print("SHELLPROXY_URL" . "=[" . ($ENV{SHELLPROXY_URL}) . "]\n");
$? = 0 << 8;

exit $? >> 8;
