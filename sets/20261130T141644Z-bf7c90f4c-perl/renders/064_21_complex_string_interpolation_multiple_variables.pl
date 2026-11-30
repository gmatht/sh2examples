#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
use Sys::Hostname qw(hostname);

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$ENV{HOSTNAME} //= hostname();

my $message;

$message = ("Hello " . __sh_str((((defined($ENV{USER}) && length($ENV{USER})) ? $ENV{USER} : "guest"))) . " from " . __sh_str((((defined($ENV{HOSTNAME}) && length($ENV{HOSTNAME})) ? $ENV{HOSTNAME} : "localhost"))) // '');  # line 4
say $message;  # line 5
$? = 0 << 8;

exit $? >> 8;
