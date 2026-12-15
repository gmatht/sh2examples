#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our $CHILD_ERROR = 0;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__nocasematch = 0;
my $p;

$p = ("/usr/local/bin/example" // '');  # line 5
$CHILD_ERROR = ((($__nocasematch) ? lc(__sh_str(((__sh_str($p) =~ s{^.*/}{}r)))) eq lc('example') : __sh_str(((__sh_str($p) =~ s{^.*/}{}r))) eq 'example')) ? 0 : 1;
if ((($__nocasematch) ? lc(__sh_str(((__sh_str($p) =~ s{^.*/}{}r)))) eq lc('example') : __sh_str(((__sh_str($p) =~ s{^.*/}{}r))) eq 'example')) {
    print "it is example\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
