#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $p;
my $result;

$p = ("/home/user/script" // '');  # line 4
$result = do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str(((__sh_str($p) =~ s{^/}{}r)))));  # line 5
    $? = 0 << 8;
;; } $__cap =~ s/\n+\z//; $__cap };
say $result;  # line 6
$? = 0 << 8;

exit $? >> 8;
