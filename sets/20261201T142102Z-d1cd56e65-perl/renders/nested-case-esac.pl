#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 4
if ((__sh_str($__sh_args[0])) =~ /^(?:start)$/) {
    print "Starting...\n";
    $? = 0 << 8;
        $? = 0 << 8;
    if ((__sh_str($__sh_args[1])) =~ /^(?:fast)$/) {
        print "Fast start\n";
        $? = 0 << 8;
        $? = 0 << 8;
    } elsif ((__sh_str($__sh_args[1])) =~ /^(?:slow)$/) {
        print "Slow start\n";
        $? = 0 << 8;
        $? = 0 << 8;
    }
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:stop)$/) {
    print "Stopping...\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str($__sh_args[0])) =~ /^(?:restart)$/) {
    print "Restarting...\n";
    $? = 0 << 8;
        $? = 0 << 8;
    if ((__sh_str($__sh_args[1])) =~ /^(?:soft)$/) {
        print "Soft restart\n";
        $? = 0 << 8;
        $? = 0 << 8;
    } elsif ((__sh_str($__sh_args[1])) =~ /^(?:hard)$/) {
        print "Hard restart\n";
        $? = 0 << 8;
        $? = 0 << 8;
    }
}

exit $? >> 8;
