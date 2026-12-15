#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $tmp;
my $opt;
my $configfile;

$? = 0 << 8;  # line 3
if ((__sh_str(($opt // ''))) =~ /^(?:)$/) {
} elsif ((__sh_str(($opt // ''))) =~ /^(?:configfile=.*)$/) {
    $tmp = (((__sh_str(($opt // '')) =~ s{^.*?=}{}r)) // '');
} else {
    print "default\n";
    $? = 0 << 8;
    $? = 0 << 8;
}
print("tmp" . "=[" . __sh_str((($tmp // ''))) . "]\n");
$? = 0 << 8;
print("configfile" . "=[" . __sh_str((($configfile // ''))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
