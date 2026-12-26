#!/usr/bin/env perl
use strict;
use warnings;
my $var;

for my $__loop_var ("BASH_ENV", "ENV", "MAIL") {
    $var = $__loop_var;
    ((((system("eval", "test", "\\\${" . $var . "+y}")) == 0) && ((system("unset", join(' ', split(' ', $var)))) == 0)) || ((system(":")) == 0));
}
printf("parsed OK\n", );
