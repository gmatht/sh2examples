#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $complex_var;

print "Testing complex parameter expansions...\n";
$? = 0 << 8;
$complex_var = ("hello world" // '');
say ((__sh_str($complex_var) =~ s{^.*?o}{}r));  # line 6
say ((__sh_str($complex_var) =~ s{^.*o}{}r));  # line 7
say ((__sh_str($complex_var) =~ s{o[^o]*$}{}r));  # line 8
say ((__sh_str($complex_var) =~ s{o.*$}{}r));  # line 9
$? = 0 << 8;

exit $? >> 8;
