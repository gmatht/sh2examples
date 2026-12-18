#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my $name;
my $num;

open my $__fh, '>', "/tmp/088_data.txt" or die "Cannot write file: $!\n";
print {$__fh} "b:2\n";
close $__fh;
$? = 0 << 8;
open my $__fh, '>>', "/tmp/088_data.txt" or die "Cannot write file: $!\n";
print {$__fh} "a:1\n";
close $__fh;
$? = 0 << 8;
open my $__fh, '>>', "/tmp/088_data.txt" or die "Cannot write file: $!\n";
print {$__fh} "c:3\n";
close $__fh;
$? = 0 << 8;
my $__wr_buf = do { my $__cap = ''; open(my $__wo, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', \$__cap) or die "capture: $!\n"; { local *STDIN; open(STDIN, '<', '/tmp/088_data.txt') or die "read: $!\n"; my $__sh_loop_rc0 = 0;  # line 7
while (do { my $__rd = <STDIN>; if (defined $__rd) { chomp $__rd; ($name, $num) = split(/[:]/, $__rd, 2); 1 } else { 0 } }) {
    say __sh_str((($num // ''))) . " " . __sh_str((($name // '')));
    $? = 0 << 8;
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;
 } open(STDOUT, '>&', $__wo) or die "capture: $!\n"; close($__wo); $__cap };
my @__wr = split(/\n/, $__wr_buf); @__wr = sort { use POSIX qw(setlocale LC_COLLATE); use locale; setlocale(LC_COLLATE, ""); our ($a, $b); __sh_num($a) <=> __sh_num($b) } @__wr; print "$_\n" for @__wr; $? = 0 << 8;
do { unlink('/tmp/088_data.txt'); $? = 0 << 8; };  # line 10

exit $? >> 8;
