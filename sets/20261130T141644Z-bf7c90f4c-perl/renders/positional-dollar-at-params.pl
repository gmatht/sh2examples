#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $a;

sub show {  # line 3
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    say "count=" . __sh_str((scalar(@__sh_args)));
    $? = 0 << 8;
        say "all=" . __sh_str((join(' ', @__sh_args)));
    $? = 0 << 8;
        my $__sh_loop_rc0 = 0;
    for my $__a ((@__sh_args)) {
        $a = $__a;
        say "arg=" . __sh_str(($a));
        $? = 0 << 8;
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
}
show("one", "two three", "four");

exit $? >> 8;
