#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "hello");
{
    warn "syntax error near unexpected token `}'";
    exit 2;
};
