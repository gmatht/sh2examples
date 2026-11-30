#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $cpu;
my $arch;
my $basic_machine;

$? = 0 << 8;  # line 3
if ((__sh_str(($arch // ''))) =~ /^(?:i.*86|x86_64)$/) {
    $cpu = (($basic_machine // '') // '');
}
print("cpu" . "=[" . __sh_str((($cpu // ''))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
