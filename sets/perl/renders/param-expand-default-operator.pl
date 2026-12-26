#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $_BASH_VERSION__;
my $_ZSH_VERSION__;

if (($_ZSH_VERSION__)) {
    say join(' ', "zsh");
} elsif (($_BASH_VERSION__)) {
    say join(' ', "bash");
}
