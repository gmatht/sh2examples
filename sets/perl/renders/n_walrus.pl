#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;

$CHILD_ERROR = ((do { require Time::HiRes; my @__s = Time::HiRes::stat('/tmp/walrus_f'); @__s && $__s[9] > $__s[8] })) ? 0 : 1;  # line 2
if ((do { require Time::HiRes; my @__s = Time::HiRes::stat('/tmp/walrus_f'); @__s && $__s[9] > $__s[8] })) {
    print "modified\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    print "not_modified\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
