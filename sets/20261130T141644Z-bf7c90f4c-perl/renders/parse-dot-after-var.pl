#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

my $DEST;

$DEST = ("/path/to/file" // '');
$ENV{DEST} = ${DEST} if exists $ENV{DEST};
if (1) {
    print "failed\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}
print("DEST=[/path/to/file]\n");
$? = 0 << 8;

exit $? >> 8;
