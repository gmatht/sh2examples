#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): subshell
{
    # TODO(unsupported): builtin export
    # TODO(unsupported): builtin export
    # TODO(unsupported): subshell
    {
        # TODO(unsupported): builtin unset
        say join(' ', "Inner: LOG_LEVEL=" . $ENV{LOG_LEVEL} . ", DEBUG=" . ((($ENV{DEBUG} // "") ne "") ? $ENV{DEBUG} : "unset"));
    };
    say join(' ', "Outer: LOG_LEVEL=" . $ENV{LOG_LEVEL} . ", DEBUG=" . $ENV{DEBUG});
};
# 5 construct(s) lowered to TODO markers
