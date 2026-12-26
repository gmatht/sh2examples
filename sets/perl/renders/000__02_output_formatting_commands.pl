#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $perl_result;
my $sha256_result;
my $sha512_result;
my $strings_result;
my $tee_result;

say join(' ', "=== Output and Formatting Commands ===");
say join(' ', "Echo result: " . "Hello from backticks");
say join(' ', "Printf result: " . "Number: 42, String: test");
say join(' ', "=== Compression Commands ===");
say join(' ', "=== Network Commands ===");
say join(' ', "=== Process Management Commands ===");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
say join(' ', "=== Checksum Commands ===");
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
say join(' ', "=== I/O Redirection Commands ===");
# TODO(unsupported): capture body stmt
$tee_result = qx{};
say join(' ', "Tee result: " . $tee_result);
say join(' ', "=== Perl Command ===");
$perl_result = qx{'perl' '-e' 'print "Hello from Perl\\\\n"'};
say join(' ', "Perl result: " . $perl_result);
unlink "\"test_checksum.txt\"", "\"test_tee.txt\"";
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 3 construct(s) lowered to TODO markers
