#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $filename;
my $basename;
my $extension;

$filename = ("my_file.txt" // '');
$basename = (((__sh_str($filename) =~ s{\.[^.]*$}{}r)) // '');  # line 5
$extension = (((__sh_str($filename) =~ s{^.*\.}{}r)) // '');  # line 6
say "Basename: " . __sh_str(($basename));
$? = 0 << 8;
say "Extension: " . __sh_str(($extension));
$? = 0 << 8;
say "Uppercase: MY_FILE.TXT";  # line 10
$? = 0 << 8;
say "Lowercase: my_file.txt";  # line 11
$? = 0 << 8;

exit $? >> 8;
