#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $greeting;
my $x;

$greeting = ("hi" // '');
$x = do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     say $greeting;  # line 8
    $? = 0 << 8;
    $? = 0 << 8;
    print "second\n";
    $? = 0 << 8;
    $? = 0 << 8;
;; } $__cap =~ s/\n+\z//; $__cap };
say $x;  # line 9
$? = 0 << 8;
print(__sh_str(($x)) . "\n");  # line 10
$? = 0 << 8;

exit $? >> 8;
