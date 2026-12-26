#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $matched;

# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp_file.txt") or die;
    say join(' ', "content");
        open(STDOUT, ">&", $__sv1);
}
system("grep", "-h", "content", "temp_file.txt");
system("grep", "-H", "content", "temp_file.txt");
# TODO(unsupported): pipeline stmt
(qx{'echo' 'text with pattern in it' | 'grep' '--color=always' 'pattern'} || ((system("echo", "Color not supported")) == 0));
((((system("grep", "-q", "pattern", "temp_file.txt")) == 0) && ((system("echo", "found")) == 0)) || ((system("echo", "not found")) == 0));
unlink "\"temp_file.txt\"";
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  grep_exit: " . (($? >> 8)));
say join(' ', "  match_count: " . $matched);
# 4 construct(s) lowered to TODO markers
