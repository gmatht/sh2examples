#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 3
if ((__sh_str(__sh_str(($__sh_args[0])) . "-" . (do { my $__sh_cap; $__sh_cap = (require POSIX, (POSIX::uname())[0]); $? = 0 << 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap }))) =~ /^(?:regex-Linux)$/) {
    print "Linux\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str(__sh_str(($__sh_args[0])) . "-" . (do { my $__sh_cap; $__sh_cap = (require POSIX, (POSIX::uname())[0]); $? = 0 << 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap }))) =~ /^(?:regex-.*)$/) {
    say "Other: " . (do { my $__sh_cap; $__sh_cap = (require POSIX, (POSIX::uname())[0]); $? = 0 << 8; $__sh_cap =~ s/\n+\z// if defined $__sh_cap; $__sh_cap });
    $? = 0 << 8;
}

exit $? >> 8;
