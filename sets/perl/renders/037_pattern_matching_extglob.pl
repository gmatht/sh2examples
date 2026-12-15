#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

my $f1;
my $f2;

print "== extglob ==\n";
$? = 0 << 8;
$? = 0 << 8;  # line 7
$f1 = ("file.js" // '');
$f2 = ("thing.min.js" // '');
if ((('file.js') =~ /(?s)\.js$/) && (('file.js') !~ /(?s).*\.min\.js$/)) {
    print "f1-ok\n";
    $? = 0 << 8;
} else {
    }
if (!((('thing.min.js') =~ /(?s)\.js$/) && (('thing.min.js') !~ /(?s).*\.min\.js$/))) {
    print "f2-filtered\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
