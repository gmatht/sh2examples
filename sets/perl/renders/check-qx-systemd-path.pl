#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$CHILD_ERROR = (-d '/run/systemd/system') ? 0 : 1;
if (-d '/run/systemd/system') {
    print "systemd\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}
say "exit: " . __sh_str(($CHILD_ERROR));  # line 7
$? = 0 << 8; $CHILD_ERROR = $? >> 8;
$? = 0 << 8; $CHILD_ERROR = $? >> 8;

exit $? >> 8;
