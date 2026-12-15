#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $var;

$? = 0 << 8;  # line 4
if ((__sh_str(do { my $__cap = do { my $__t = ($var // '') . "\n"; $__t =~ tr/A-Z/a-z/; $__t }; $__cap =~ s/\n+\z//; $__cap })) =~ /^(?:.*[0-9].*)$/) {
    $? = 0 << 8;
    if ((__sh_str(lc(__sh_str(($var // ''))))) =~ /^(?:.*pattern.*)$/) {
        print "Double nested pattern\n";
        $? = 0 << 8;
        $? = 0 << 8;
    } else {
        print "Single nested pattern\n";
        $? = 0 << 8;
        $? = 0 << 8;
    }
} else {
    print "No numbers\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
