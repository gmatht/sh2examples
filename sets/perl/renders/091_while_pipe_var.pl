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

my $count;
my $line;

$count = (0 // '');  # line 4
my $__wr_buf = do { my $__cap = ''; open(my $__wo, '>&', \*STDOUT) or die "capture: $!\n"; close(STDOUT); open(STDOUT, '>', \$__cap) or die "capture: $!\n"; { local *STDIN; open(STDIN, '<', '/etc/passwd') or die "read: $!\n"; my $__sh_loop_rc0 = 0;  # line 5
while (do { my $__rd = <STDIN>; if (defined $__rd) { chomp $__rd; $line = $__rd; 1 } else { 0 } }) {
    $count = (int((__sh_num(__sh_num($count)) + __sh_num(1))) // '');
    say __sh_str(($count)) . ": " . __sh_str((($line // '')));
    $? = 0 << 8;
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;
 } open(STDOUT, '>&', $__wo) or die "capture: $!\n"; close($__wo); $__cap };
my @__wr = split(/\n/, $__wr_buf); @__wr = @__wr[0 .. 2] if @__wr > 3; print "$_\n" for @__wr; $? = 0 << 8;

exit $? >> 8;
