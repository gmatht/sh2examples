#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $result;

$result = do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     print("import re\nname = \"world\"\nprint(f'Hello, {name}!')\n");  # line 6
    $? = 0 << 8;
    $? = 0 << 8;
;; } $__cap =~ s/\n+\z//; $__cap };
print("heredoc content=[" . __sh_str(($result)) . "]\n");  # line 12
$? = 0 << 8;

exit $? >> 8;
