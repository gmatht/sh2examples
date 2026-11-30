#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $name;

$name = ("John Doe" // '');
say "Hello John_Doe";
$? = 0 << 8;
say "Length: 8";
$? = 0 << 8;
say "First: " . __sh_str((join(' ', "John")));
say "Last: " . __sh_str((join(' ', substr($name, -3))));  # line 8
$? = 0 << 8;

exit $? >> 8;
