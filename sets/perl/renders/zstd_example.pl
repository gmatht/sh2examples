#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/rp2.fw") or die;
    system("zstd", "-dc", "/usr/lib/firmware/rp2.fw.zst");
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "Decompressed rp2 firmware");
say join(' ', "exit: " . (($? >> 8)));
