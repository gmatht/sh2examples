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

my $i;
my $j;

for my $__i (("1", "2", "3", "4", "5")) {
    $i = $__i;
    say "Number: " . __sh_str(($i));
    $? = 0 << 8;
}
for my $__i (("1", "2", "3")) {
    $i = $__i;
    $j = (int((__sh_num(__sh_num(($j // ''))) + __sh_num(1))) // '');
}
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str(($j // ''))));  # line 8
$i = ("0" // '');
my $__sh_loop_rc0 = 0;
while (int(__sh_num($i)) < int(10)) {
    say "Counter: " . __sh_str(($i));
    $? = 0 << 8;
    $i = (int((__sh_num(__sh_num($i)) + __sh_num(1))) // '');
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;

exit $? >> 8;
