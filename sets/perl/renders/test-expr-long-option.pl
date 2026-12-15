#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$CHILD_ERROR = ((join(' ', @__sh_args) =~ /^(?s).*--view.*$/)) ? 0 : 1;
if ((join(' ', @__sh_args) =~ /^(?s).*--view.*$/)) {
    print "view mode\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
