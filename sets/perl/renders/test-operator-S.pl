#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((-S ("/dev/null"))) {
    say join(' ', "is a socket");
}
if ((-S ("/dev/null"))) {
    say join(' ', "is a socket");
}
((((system("test", "-S", "/dev/null")) == 0) && ((system("echo", "is_socket: yes")) == 0)) || ((system("echo", "is_socket: no")) == 0));
say join(' ', "done: " . (($? >> 8)));
