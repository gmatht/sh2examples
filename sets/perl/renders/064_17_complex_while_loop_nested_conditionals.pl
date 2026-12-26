#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $home;
my $shell;
my $uid;
my $user;

{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/etc/passwd") or die;
    while (system("read", "-r", "user", "pass", "uid", "gid", "info", "home", "shell")) {
        if ((($uid > 1000) && ($shell != "/bin/false"))) {
            if ((($home) eq ("~^/home/"))) {
                say join(' ', "User: " . $user . " (UID: " . $uid . ") - " . $home);
            }
        }
    }
        open(STDIN, "<&", $__sv0);
}
