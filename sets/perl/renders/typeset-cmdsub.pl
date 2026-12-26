#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $arr;
my $comb;
my $comb2;
my $global_var;
my $lc;
my $n;
my $original;
my $plain;
my $ref;
my $rovar;
my $tracetest;
my $uc;
my $x;
my @arr;
my @singlearr;
my %assoc;

say join(' ', "=== typeset -i (integer attribute) ===");
# TODO(unsupported): builtin unset
system("typeset", "-i", "n=42");
say join(' ', "After 'typeset -i n=42': n='" . $n . "'");
# TODO(unsupported): call int
$n = 0;
say join(' ', "After 'n=n+1':          n='" . $n . "' (integer arithmetic applied)");
# TODO(unsupported): call int
$n = 0;
say join(' ', "After 'n=\"hello\"':     n='" . $n . "' (assigns 0; non-numeric string becomes 0)");
say "";
say join(' ', "=== typeset -r (readonly attribute) ===");
# TODO(unsupported): builtin unset
system("typeset", "-r", "rovar=", "immutable");
say join(' ', "After 'typeset -r rovar=immutable': rovar='" . $rovar . "'");
say join(' ', "(Attempting 'rovar=change' would cause an error; skipped for safety.)");
say "";
say join(' ', "=== typeset -l (lowercase attribute) ===");
# TODO(unsupported): builtin unset
system("typeset", "-l", "lc=", "HELLO WORLD");
say join(' ', "After 'typeset -l lc=\"HELLO WORLD\"': lc='" . $lc . "'");
$lc = "another test";
say join(' ', "After 'lc=\"ANOTHER TEST\"':           lc='" . $lc . "'");
say "";
say join(' ', "=== typeset -u (uppercase attribute) ===");
# TODO(unsupported): builtin unset
system("typeset", "-u", "uc=", "hello world");
say join(' ', "After 'typeset -u uc=\"hello world\"': uc='" . $uc . "'");
$uc = "ANOTHER TEST";
say join(' ', "After 'uc=\"another test\"':            uc='" . $uc . "'");
say "";
say join(' ', "=== typeset -x (export attribute) ===");
# TODO(unsupported): builtin unset
system("typeset", "-x", "myexport=", "exported_value");
say join(' ', "After 'typeset -x myexport=exported_value'");
say join(' ', "Variable is exported:");
(qx{'env' | 'grep' '^myexport='} || ((system("echo", "(myexport not found in env — possible scope issue)")) == 0));
say "";
say join(' ', "=== typeset -a (indexed array) ===");
# TODO(unsupported): builtin unset
system("typeset", "-a", (@arr = ("10", "20", "30")));
say join(' ', "After 'typeset -a arr=(10 20 30)': arr=(" . join(' ', @arr) . ")");
say join(' ', "arr[0]='" . $arr[0] . "' arr[1]='" . $arr[1] . "' arr[2]='" . $arr[2] . "'");
say "";
say join(' ', "=== typeset -A (associative array) ===");
# TODO(unsupported): builtin unset
system("typeset", "-A", (%assoc = ("[key1]=value1", "[key2]=value2")));
say join(' ', "After 'typeset -A assoc=([key1]=value1 [key2]=value2)'");
say join(' ', "assoc[key1]='" . $assoc{"key1"} . "'  assoc[key2]='" . $assoc{"key2"} . "'");
say "";
say join(' ', "=== typeset -n (name reference) ===");
# TODO(unsupported): builtin unset
$original = "I am the original";
system("typeset", "-n", "ref=original");
say join(' ', "After 'typeset -n ref=original':");
say join(' ', "original='" . $original . "'");
say join(' ', "ref='" . $ref . "'");
$ref = "Changed via ref";
say join(' ', "After 'ref=\"Changed via ref\"':");
say join(' ', "original='" . $original . "'");
say join(' ', "ref='" . $ref . "'");
{
        open(my $__sv2, ">&", \*STDERR) or die;
        open(STDERR, ">", "/dev/null") or die;
    # TODO(unsupported): builtin unset
        open(STDERR, ">&", $__sv2);
}
say "";
say join(' ', "=== typeset -f (display function definition) ===");
sub myfunc {
    say join(' ', "Inside myfunc");
    $x = "5";
    say join(' ', "x=" . $x);
}
say join(' ', "Output of 'typeset -f myfunc':");
system("typeset", "-f", "myfunc");
say "";
say join(' ', "=== typeset -F (list function names) ===");
system("typeset", "-F", "myfunc");
say "";
say join(' ', "=== typeset -g (global scope in function) ===");
sub set_global {
    system("typeset", "-g", "global_var=", "I am global");
}
set_global();
say join(' ', "After set_global(): global_var='" . $global_var . "'");
say "";
say join(' ', "=== typeset -t (trace attribute) ===");
system("typeset", "-t", "tracetest=traced");
say join(' ', "After 'typeset -t tracetest=traced': (trace attribute set)");
say join(' ', "tracetest='" . $tracetest . "'");
say "";
say join(' ', "=== typeset -p (print attribute info) ===");
# TODO(unsupported): builtin unset
system("typeset", "-i", "printtest=99");
system("typeset", "-r", "printtest");
say join(' ', "After 'typeset -i -r printtest=99':");
system("typeset", "-p", "printtest");
say "";
say join(' ', "=== combined: typeset -il (integer + lowercase) ===");
# TODO(unsupported): builtin unset
system("typeset", "-il", "comb=42");
say join(' ', "After 'typeset -il comb=42': comb='" . $comb . "' (integer + lowercase)");
# TODO(unsupported): call lc
$comb = 0;
say join(' ', "After 'comb=comb+1':    comb='" . $comb . "' (integer arithmetic active)");
say "";
say join(' ', "=== combined: typeset -iu (integer + uppercase) ===");
# TODO(unsupported): builtin unset
system("typeset", "-iu", "comb2=99");
say join(' ', "After 'typeset -iu comb2=99': comb2='" . $comb2 . "' (integer + uppercase)");
# TODO(unsupported): call uc
$comb2 = 0;
say join(' ', "After 'comb2=comb2+1': comb2='" . $comb2 . "' (integer arithmetic active)");
say "";
say join(' ', "=== typeset -a (indexed array, individual element) ===");
# TODO(unsupported): builtin unset
system("typeset", "-a", "singlearr");
$singlearr[0] = "first";
$singlearr[1] = "second";
say join(' ', "singlearr[0]='" . $singlearr[0] . "'  singlearr[1]='" . $singlearr[1] . "'");
say "";
say join(' ', "=== typeset (no flag) ===");
# TODO(unsupported): builtin unset
system("typeset", "plain=", "just a string");
say join(' ', "After 'typeset plain=\"just a string\"': plain='" . $plain . "'");
say "";
say join(' ', "=== Demonstration complete. ===");
# 18 construct(s) lowered to TODO markers
