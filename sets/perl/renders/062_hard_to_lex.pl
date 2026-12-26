#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $array;
my $complex_var;
my $message;
my $param1;
my $param2;
my $param3;
my $result;
my $var1;
my $var2;
my $var3;
my @array;

say join(' ', "Testing ambiguous operators...");
$result = 512;
say join(' ', "2**3**2 = " . $result);
say join(' ', "Testing complex parameter expansions...");
$complex_var = "hello world";
say join(' ', do { my $__t = $complex_var; $__t =~ s{^.*o}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{^.*?o}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{o.*$}//; $__t });
say join(' ', do { my $__t = $complex_var; $__t =~ s{o.*?$}//; $__t });
say join(' ', "Testing complex here-documents...");
print "This is a test line\nThis is not a test line\nThis is another test line\n";
say join(' ', "Testing nested arithmetic...");
$result = 40;
say join(' ', "Complex arithmetic: " . $result);
say join(' ', "Testing nested command substitution...");
say join(' ', "Current dir: " . ((($ENV{PWD} // "") ne "") ? $ENV{PWD} : "\$(pwd)"));
say join(' ', "User: " . ((($ENV{USER} // "") ne "") ? $ENV{USER} : "\$(whoami)"));
say join(' ', "Testing process substitution...");
say join(' ', "Testing complex brace expansion...");
say join(' ', "a1x", "a1y", "a1z", "a2x", "a2y", "a2z", "a3x", "a3y", "a3z", "b1x", "b1y", "b1z", "b2x", "b2y", "b2z", "b3x", "b3y", "b3z", "c1x", "c1y", "c1z", "c2x", "c2y", "c2z", "c3x", "c3y", "c3z");
say join(' ', "Testing simple case patterns...");
if (($ARGV[0]) =~ m{^(?:"test")$}) {
    say join(' ', "Matched test");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "Default case");
}
sub complex_function {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "Param1: " . $param1);
    say join(' ', "Param2: " . $param2);
    say join(' ', "Param3: " . $param3);
    # TODO(unsupported): local
    say join(' ', "Result: " . $result);
}
say join(' ', "Testing simple pipeline...");
qx{'ls' '-l' '-a' | 'grep' '^d' | 'head' '-5'};
say join(' ', "Testing mixed arithmetic...");
$result = 776;
say join(' ', "Mixed base result: " . $result);
say join(' ', "Testing complex string interpolation...");
$message = "Hello, " . ((($ENV{USER} // "") ne "") ? $ENV{USER} : "\$(whoami)") . "! Your home is " . ((($ENV{HOME} // "") ne "") ? $ENV{HOME} : "\$(echo ~)");
say join(' ', $message);
say join(' ', "Testing simple test expressions...");
if ((-f ("file.txt"))) {
    say join(' ', "File exists");
} else {
    say join(' ', "File does not exist");
}
say join(' ', "Testing complex array operations...");
(push @array, "item4");
say join(' ', "Array: " . join(' ', @array));
say join(' ', "Length: " . join(' ', scalar(@array)));
say join(' ', "First item: " . $array[0]);
sub test_locals {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "Var1: " . $var1);
    say join(' ', "Var2: " . $var2);
    say join(' ', "Var3: " . $var3);
}
complex_function("test\"quote", "second_param", "third\"param");
test_locals("hello", "world");
# 7 construct(s) lowered to TODO markers
