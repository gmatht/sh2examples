#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $result;

$result = do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     print("This is a test with an apostrophe: it's here.\n");  # line 3
    $? = 0 << 8;
    $? = 0 << 8;
;; } $__cap =~ s/\n+\z//; $__cap };
print("heredoc content=[" . __sh_str(($result)) . "]\n");  # line 7
$? = 0 << 8;

exit $? >> 8;
