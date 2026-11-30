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
my $__argc = @ARGV;
my $RESULT;

sub test {  # line 5
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    print "hello world\n";
    $? = 0 << 8;
    $RESULT = ("test" // '');
    $ENV{RESULT} = ${RESULT} if exists $ENV{RESULT};
}
print("RESULT" . "=[" . __sh_str(($RESULT)) . "]\n");
$? = 0 << 8;

exit $? >> 8;
