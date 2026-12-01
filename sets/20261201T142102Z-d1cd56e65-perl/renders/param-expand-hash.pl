#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $MAXWAIT;

$MAXWAIT = ("20 10" // '');
$ENV{MAXWAIT} = ${MAXWAIT} if exists $ENV{MAXWAIT};
if ((0+__sh_str(((__sh_str($MAXWAIT) =~ s{ [^ ]*$}{}r)))) > (0+__sh_str(((__sh_str($MAXWAIT) =~ s{^.*? }{}r))))) {
    print "compare done\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
