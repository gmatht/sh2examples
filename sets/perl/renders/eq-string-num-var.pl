#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__nocasematch = 0;
my $i;

my $__sh_loop_rc0 = 0;
for my $__i (("1", "2", "3")) {
    $i = $__i;
$? = ((!($i ne "2")) ? 0 : 1) << 8; $CHILD_ERROR = $? >> 8;
if (!($i ne "2")) {
    say "hit=" . __sh_str(($i));
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8; $CHILD_ERROR = $? >> 8;
if ((($__nocasematch) ? lc(__sh_str($CHILD_ERROR)) eq lc('0') : __sh_str($CHILD_ERROR) eq '0')) {
    print "status-zero\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    }
$? = 0 << 8; $CHILD_ERROR = $? >> 8;  # line 8
$CHILD_ERROR = ((($__nocasematch) ? lc(__sh_str($CHILD_ERROR)) eq lc('0') : __sh_str($CHILD_ERROR) eq '0')) ? 0 : 1;
if ((($__nocasematch) ? lc(__sh_str($CHILD_ERROR)) eq lc('0') : __sh_str($CHILD_ERROR) eq '0')) {
    print "status-zero2\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 1 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
