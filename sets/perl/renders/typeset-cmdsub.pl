#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my $ref;

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $n;
my $rovar;
my $lc;
my $uc;
my $myexport;
my @arr;
my $original;
my $global_var;
my $tracetest;
my $printtest;
my $comb;
my $comb2;
my @singlearr;
my $plain;
my $hello;
my %assoc;
my $x;
my $arr;
my $singlearr;
my $assoc;

print "=== typeset -i (integer attribute) ===\n";
$? = 0 << 8;
do {  undef $n; delete $ENV{n};  # line 10
$? = 0 << 8; };
do { $n = '42';  # line 11
$? = 0 << 8; };
print "After 'typeset -i n=42': n='" . __sh_str(($n)) . "'\n";  # line 12
$? = 0 << 8;
$n = (int((__sh_num(__sh_num($n)) + __sh_num(1))) // '');
print "After 'n=n+1':          n='" . __sh_str(($n)) . "' (integer arithmetic applied)\n";  # line 14
$? = 0 << 8;
$n = (int(__sh_num(($hello // ''))) // '');
print "After 'n=\"hello\"':     n='" . __sh_str(($n)) . "' (assigns 0; non-numeric string becomes 0)\n";  # line 16
$? = 0 << 8;
print "\n";  # line 17
$? = 0 << 8;
print "=== typeset -r (readonly attribute) ===\n";
$? = 0 << 8;
do {  undef $rovar; delete $ENV{rovar};  # line 21
$? = 0 << 8; };
$rovar = ("immutable" // '');  # line 22
print "After 'typeset -r rovar=immutable': rovar='" . __sh_str(($rovar)) . "'\n";  # line 23
$? = 0 << 8;
print "(Attempting 'rovar=change' would cause an error; skipped for safety.)\n";
$? = 0 << 8;
print "\n";  # line 25
$? = 0 << 8;
print "=== typeset -l (lowercase attribute) ===\n";
$? = 0 << 8;
do {  undef $lc; delete $ENV{lc};  # line 29
$? = 0 << 8; };
$lc = ("hello world" // '');  # line 30
print "After 'typeset -l lc=\"HELLO WORLD\"': lc='" . __sh_str(($lc)) . "'\n";  # line 31
$? = 0 << 8;
$lc = ("another test" // '');
print "After 'lc=\"ANOTHER TEST\"':           lc='" . __sh_str(($lc)) . "'\n";  # line 33
$? = 0 << 8;
print "\n";  # line 34
$? = 0 << 8;
print "=== typeset -u (uppercase attribute) ===\n";
$? = 0 << 8;
do {  undef $uc; delete $ENV{uc};  # line 38
$? = 0 << 8; };
$uc = ("HELLO WORLD" // '');  # line 39
print "After 'typeset -u uc=\"hello world\"': uc='" . __sh_str(($uc)) . "'\n";  # line 40
$? = 0 << 8;
$uc = ("ANOTHER TEST" // '');
print "After 'uc=\"another test\"':            uc='" . __sh_str(($uc)) . "'\n";  # line 42
$? = 0 << 8;
print "\n";  # line 43
$? = 0 << 8;
print "=== typeset -x (export attribute) ===\n";
$? = 0 << 8;
do {  undef $myexport; delete $ENV{myexport};  # line 47
$? = 0 << 8; };
do { $myexport = 'exported_value'; $ENV{myexport} = 'exported_value';  # line 48
$? = 0 << 8; };
print "After 'typeset -x myexport=exported_value'\n";
$? = 0 << 8;
print "Variable is exported:\n";
$? = 0 << 8;
do { my @__m = grep { /^myexport=/ } map { "$_=$ENV{$_}" } sort keys %ENV; if (@__m) { print STDOUT join("\n", @__m), "\n"; $? = 0 << 8; } else { print STDOUT '(myexport not found in env — possible scope issue)', "\n"; $? = 1 << 8; } };print "\n";  # line 53
$? = 0 << 8;
print "=== typeset -a (indexed array) ===\n";
$? = 0 << 8;
do {  undef @arr; delete $ENV{arr};  # line 57
$? = 0 << 8; };
@arr = ("10", "20", "30");  # line 58
say "After 'typeset -a arr=(10 20 30)': arr=(" . __sh_str((join(' ', @arr))) . ")";  # line 59
say "arr[0]='" . __sh_str(($arr[0])) . "' arr[1]='" . __sh_str(($arr[1])) . "' arr[2]='" . __sh_str(($arr[2])) . "'";  # line 60
print "\n";  # line 61
$? = 0 << 8;
print "=== typeset -A (associative array) ===\n";
$? = 0 << 8;
do {  undef %assoc; delete $ENV{assoc};  # line 65
$? = 0 << 8; };
%assoc = ("key1", "value1", "key2", "value2");  # line 66
print "After 'typeset -A assoc=([key1]=value1 [key2]=value2)'\n";
$? = 0 << 8;
say "assoc[key1]='" . __sh_str(($assoc{'key1'})) . "'  assoc[key2]='" . __sh_str(($assoc{'key2'})) . "'";  # line 68
print "\n";  # line 69
$? = 0 << 8;
print "=== typeset -n (name reference) ===\n";
$? = 0 << 8;
do {  undef $original; delete $ENV{original}; undef $ref; delete $ENV{ref};  # line 73
$? = 0 << 8; };
$original = ("I am the original" // '');
$? = 0 << 8;  # line 75
print "After 'typeset -n ref=original':\n";
$? = 0 << 8;
print "original='" . __sh_str(($original)) . "'\n";  # line 77
$? = 0 << 8;
print "ref='" . __sh_str(($original)) . "'\n";  # line 78
$? = 0 << 8;
$original = ("Changed via ref" // '');
print "After 'ref=\"Changed via ref\"':\n";
$? = 0 << 8;
print "original='" . __sh_str(($original)) . "'\n";  # line 81
$? = 0 << 8;
print "ref='" . __sh_str(($original)) . "'\n";  # line 82
$? = 0 << 8;
$? = 0 << 8;  # line 83
print "\n";  # line 84
$? = 0 << 8;
print "=== typeset -f (display function definition) ===\n";
$? = 0 << 8;
sub myfunc {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    print "Inside myfunc\n";
    $? = 0 << 8;
    my $x = ("5" // '');
    say "x=" . __sh_str(($x));
    $? = 0 << 8;
}
print "Output of 'typeset -f myfunc':\n";
$? = 0 << 8;
print("myfunc () \n{ \n    echo \"Inside myfunc\";\n    local x=5;\n    echo \"x=\$x\"\n}\n");  # line 94
$? = 0 << 8;
print "\n";  # line 95
$? = 0 << 8;
print "=== typeset -F (list function names) ===\n";
$? = 0 << 8;
print("myfunc\n");  # line 99
$? = 0 << 8;
print "\n";  # line 100
$? = 0 << 8;
print "=== typeset -g (global scope in function) ===\n";
$? = 0 << 8;
sub set_global {  # line 104
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    $global_var = ("I am global" // '');
    $? = 0 << 8;
}
set_global();  # line 107
print "After set_global(): global_var='" . __sh_str(($global_var)) . "'\n";  # line 108
$? = 0 << 8;
print "\n";  # line 109
$? = 0 << 8;
print "=== typeset -t (trace attribute) ===\n";
$? = 0 << 8;
$tracetest = ("traced" // '');  # line 113
print "After 'typeset -t tracetest=traced': (trace attribute set)\n";
$? = 0 << 8;
print "tracetest='" . __sh_str(($tracetest)) . "'\n";  # line 115
$? = 0 << 8;
print "\n";  # line 116
$? = 0 << 8;
print "=== typeset -p (print attribute info) ===\n";
$? = 0 << 8;
do {  undef $printtest; delete $ENV{printtest};  # line 120
$? = 0 << 8; };
do { $printtest = '99';  # line 121
$? = 0 << 8; };
print "After 'typeset -i -r printtest=99':\n";
$? = 0 << 8;
print("declare -ir printtest=\"99\"\n");  # line 124
$? = 0 << 8;
print "\n";  # line 125
$? = 0 << 8;
print "=== combined: typeset -il (integer + lowercase) ===\n";
$? = 0 << 8;
do {  undef $comb; delete $ENV{comb};  # line 129
$? = 0 << 8; };
do { $comb = lc('42');  # line 130
$? = 0 << 8; };
print "After 'typeset -il comb=42': comb='" . __sh_str(($comb)) . "' (integer + lowercase)\n";  # line 131
$? = 0 << 8;
$comb = (lc(int((__sh_num(__sh_num($comb)) + __sh_num(1)))) // '');
print "After 'comb=comb+1':    comb='" . __sh_str(($comb)) . "' (integer arithmetic active)\n";  # line 133
$? = 0 << 8;
print "\n";  # line 134
$? = 0 << 8;
print "=== combined: typeset -iu (integer + uppercase) ===\n";
$? = 0 << 8;
do {  undef $comb2; delete $ENV{comb2};  # line 137
$? = 0 << 8; };
do { $comb2 = uc('99');  # line 138
$? = 0 << 8; };
print "After 'typeset -iu comb2=99': comb2='" . __sh_str(($comb2)) . "' (integer + uppercase)\n";  # line 139
$? = 0 << 8;
$comb2 = (uc(int((__sh_num(__sh_num($comb2)) + __sh_num(1)))) // '');
print "After 'comb2=comb2+1': comb2='" . __sh_str(($comb2)) . "' (integer arithmetic active)\n";  # line 141
$? = 0 << 8;
print "\n";  # line 142
$? = 0 << 8;
print "=== typeset -a (indexed array, individual element) ===\n";
$? = 0 << 8;
do {  undef @singlearr; delete $ENV{singlearr};  # line 146
$? = 0 << 8; };
@singlearr = ();  # line 147
$singlearr[0] = ("first" // '');
$singlearr[1] = ("second" // '');
say "singlearr[0]='" . __sh_str(($singlearr[0])) . "'  singlearr[1]='" . __sh_str(($singlearr[1])) . "'";  # line 150
print "\n";  # line 151
$? = 0 << 8;
print "=== typeset (no flag) ===\n";
$? = 0 << 8;
do {  undef $plain; delete $ENV{plain};  # line 155
$? = 0 << 8; };
$plain = ("just a string" // '');  # line 156
$? = 0 << 8;
print "After 'typeset plain=\"just a string\"': plain='" . __sh_str(($plain)) . "'\n";  # line 157
$? = 0 << 8;
print "\n";  # line 158
$? = 0 << 8;
print "=== Demonstration complete. ===\n";
$? = 0 << 8;

exit $? >> 8;
