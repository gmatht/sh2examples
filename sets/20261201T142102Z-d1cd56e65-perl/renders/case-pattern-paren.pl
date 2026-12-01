#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $arch;
my $cpu;

$arch = ("x86_64" // '');  # line 3
if ((__sh_str($arch)) =~ /^(?:i.*86|x86_64)$/) {
    $cpu = ("pc" // '');
} else {
    $cpu = ("unknown" // '');
}
print("cpu" . "=[" . __sh_str((($cpu // ''))) . "]\n");
$? = 0 << 8;
$arch = ("arm64" // '');  # line 10
$? = 0 << 8;
if ((__sh_str($arch)) =~ /^(?:i.*86|x86_64)$/) {
    $cpu = ("pc" // '');
} else {
    $cpu = ("unknown" // '');
}
print("unknown: " . "cpu" . "=[" . __sh_str((($cpu // ''))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
