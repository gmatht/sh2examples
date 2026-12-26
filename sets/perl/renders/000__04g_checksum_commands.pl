#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $sha256_result;
my $sha512_result;
my $strings_result;

say join(' ', "=== Checksum Commands ===");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "test_checksum.txt") or die;
    say join(' ', "test content");
        open(STDOUT, ">&", $__sv1);
}
$sha256_result = qx{'sha256sum' 'test_checksum.txt'};
say join(' ', "SHA256 result: " . $sha256_result);
$sha512_result = qx{'sha512sum' 'test_checksum.txt'};
say join(' ', "SHA512 result: " . $sha512_result);
# TODO(unsupported): capture body stmt
$strings_result = qx{};
say join(' ', "Strings result:");
say join(' ', $strings_result);
unlink "\"test_checksum.txt\"";
say join(' ', "=== Checksum Commands Complete ===");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
