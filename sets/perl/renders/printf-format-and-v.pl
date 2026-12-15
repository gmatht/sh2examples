#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $name;

print("hi 42\n");
$? = 0 << 8;
print("a\tb\n");
$? = 0 << 8;
$name = ("foo-bar" // '');
$? = 0 << 8;
say "name=" . __sh_str(($name));  # line 6
$? = 0 << 8;

exit $? >> 8;
