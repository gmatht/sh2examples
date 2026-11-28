#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $a;

print "== Argument count ==\n";
$? = 0 << 8;
say scalar(@__sh_args);  # line 7
$? = 0 << 8;
print "== Arguments ==\n";
$? = 0 << 8;
my $__sh_loop_rc0 = 0;  # line 10
for my $__a ((@__sh_args)) {
    $a = $__a;
    say "Arg: $a";
    $? = 0 << 8;
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;

exit $? >> 8;
