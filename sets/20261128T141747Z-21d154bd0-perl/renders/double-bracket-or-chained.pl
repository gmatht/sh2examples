#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


if ((-d '/efi/Default' || -d '/boot/Default')) {
    print "found\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}
print("exit: " . (($? >> 8)), "\n");  # line 7
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
