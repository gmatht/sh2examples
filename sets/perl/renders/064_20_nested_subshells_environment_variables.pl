#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $DEBUG;

{  # line 4
    local %ENV = %ENV;
    $ENV{DEBUG} = "1";
        $ENV{LOG_LEVEL} = "verbose";
        {
        local %ENV = %ENV;
        do {  undef $DEBUG; delete $ENV{DEBUG};
$? = 0 << 8; };
        say "Inner: LOG_LEVEL=" . __sh_str(($ENV{LOG_LEVEL})) . ", DEBUG=" . __sh_str((((defined($ENV{DEBUG}) && length($ENV{DEBUG})) ? $ENV{DEBUG} : "unset")));
            }
    say "Outer: LOG_LEVEL=" . __sh_str(($ENV{LOG_LEVEL})) . ", DEBUG=" . __sh_str(($ENV{DEBUG}));
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
