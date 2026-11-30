#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__nocasematch = 0;
my $v;
my $e;
my $rv;
my $re;
my $ru;
my $rv2;
my $re2;
my $ru2;
my $p;
my $q;
my $u;

$v = ("set" // '');  # line 56
$e = ("" // '');  # line 57
say "v: plus=[" . __sh_str(((defined($v) ? q{} : q{}))) . "] alt=[" . __sh_str(((defined($v) ? "ALT" : q{}))) . "] minus=[" . __sh_str(($v)) . "] def=[" . __sh_str(((defined($v) ? $v : "DEF"))) . "] colplus=[" . __sh_str((((defined($v) && length($v)) ? "T" : q{}))) . "] colminus=[" . __sh_str((((defined($v) && length($v)) ? $v : "TD"))) . "]";
say "e: plus=[" . __sh_str(((defined($e) ? q{} : q{}))) . "] alt=[" . __sh_str(((defined($e) ? "ALT" : q{}))) . "] minus=[" . __sh_str(($e)) . "] def=[" . __sh_str(((defined($e) ? $e : "DEF"))) . "] colplus=[" . __sh_str((((defined($e) && length($e)) ? "T" : q{}))) . "] colminus=[" . __sh_str((((defined($e) && length($e)) ? $e : "TD"))) . "]";
say "u: plus=[" . __sh_str(((defined($u) ? q{} : q{}))) . "] alt=[" . __sh_str(((defined($u) ? "ALT" : q{}))) . "] minus=[" . __sh_str((($u // ''))) . "] def=[" . __sh_str(((defined($u) ? $u : "DEF"))) . "] colplus=[" . __sh_str((((defined($u) && length($u)) ? "T" : q{}))) . "] colminus=[" . __sh_str((((defined($u) && length($u)) ? $u : "TD"))) . "]";
if (length((defined($v) ? q{} : q{})) ne 0) {  # line 65
    print "vplus-true\n";
    $? = 0 << 8;
} else {
    print "vplus-false\n";
    $? = 0 << 8;
}
if (length((defined($e) ? q{} : q{})) ne 0) {  # line 66
    print "eplus-true\n";
    $? = 0 << 8;
} else {
    print "eplus-false\n";
    $? = 0 << 8;
}
if (length((defined($u) ? q{} : q{})) ne 0) {  # line 67
    print "uplus-true\n";
    $? = 0 << 8;
} else {
    print "uplus-false\n";
    $? = 0 << 8;
}
if (length((defined($v) ? "ALT" : q{})) ne 0) {  # line 68
    print "valt-true\n";
    $? = 0 << 8;
} else {
    print "valt-false\n";
    $? = 0 << 8;
}
if (length((defined($e) ? "ALT" : q{})) ne 0) {  # line 69
    print "ealt-true\n";
    $? = 0 << 8;
} else {
    print "ealt-false\n";
    $? = 0 << 8;
}
if (length((defined($u) ? "ALT" : q{})) ne 0) {  # line 70
    print "ualt-true\n";
    $? = 0 << 8;
} else {
    print "ualt-false\n";
    $? = 0 << 8;
}
if ((($__nocasematch) ? lc((defined($v) ? $v : "DEF")) eq lc('set') : (defined($v) ? $v : "DEF") eq 'set')) {  # line 73
    print "v-minus-value\n";
    $? = 0 << 8;
} else {
    }
if ((($__nocasematch) ? lc((defined($e) ? $e : "DEF")) eq lc('') : (defined($e) ? $e : "DEF") eq '')) {  # line 74
    print "e-minus-empty\n";
    $? = 0 << 8;
} else {
    }
if ((($__nocasematch) ? lc((defined($u) ? $u : "DEF")) eq lc('DEF') : (defined($u) ? $u : "DEF") eq 'DEF')) {  # line 75
    print "u-minus-default\n";
    $? = 0 << 8;
} else {
    }
if ((($__nocasematch) ? lc(__sh_str(((defined($v) && length($v)) ? $v : "TD"))) eq lc('set') : __sh_str(((defined($v) && length($v)) ? $v : "TD")) eq 'set')) {  # line 76
    print "v-colonminus-value\n";
    $? = 0 << 8;
} else {
    }
if ((($__nocasematch) ? lc(__sh_str(((defined($e) && length($e)) ? $e : "TD"))) eq lc('TD') : __sh_str(((defined($e) && length($e)) ? $e : "TD")) eq 'TD')) {  # line 77
    print "e-colonminus-default\n";
    $? = 0 << 8;
} else {
    }
if ((($__nocasematch) ? lc(__sh_str(((defined($u) && length($u)) ? $u : "TD"))) eq lc('TD') : __sh_str(((defined($u) && length($u)) ? $u : "TD")) eq 'TD')) {  # line 78
    print "u-colonminus-default\n";
    $? = 0 << 8;
} else {
    }
$rv = ((defined($v) ? $v : ($v = "VD")) // '');  # line 82
print "v-eq=[" . __sh_str(($rv)) . "] v=[" . __sh_str(($v)) . "]\n";  # line 82
$? = 0 << 8;
$re = ((defined($e) ? $e : ($e = "ED")) // '');  # line 83
print "e-eq=[" . __sh_str(($re)) . "] e=[" . __sh_str(($e)) . "]\n";  # line 83
$? = 0 << 8;
$ru = ((defined($u) ? $u : ($u = "UD")) // '');  # line 84
print "u-eq=[" . __sh_str(($ru)) . "] u=[" . __sh_str((($u // ''))) . "]\n";  # line 84
$? = 0 << 8;
$rv2 = (((defined($v) && length($v)) ? $v : ($v = "VT")) // '');  # line 85
print "v-ceq=[" . __sh_str(($rv2)) . "] v=[" . __sh_str(($v)) . "]\n";  # line 85
$? = 0 << 8;
$re2 = (((defined($e) && length($e)) ? $e : ($e = "ET")) // '');  # line 86
print "e-ceq=[" . __sh_str(($re2)) . "] e=[" . __sh_str(($e)) . "]\n";  # line 86
$? = 0 << 8;
$ru2 = (((defined($u) && length($u)) ? $u : ($u = "UT")) // '');  # line 87
print "u-ceq=[" . __sh_str(($ru2)) . "] u=[" . __sh_str((($u // ''))) . "]\n";  # line 87
$? = 0 << 8;
$p = ($__sh_args[0] // '');  # line 91
say "p(absent): plus=[" . __sh_str(((defined($p) ? q{} : q{}))) . "] alt=[" . __sh_str(((defined($p) ? "ALT" : q{}))) . "] minus=[" . __sh_str(($p)) . "] def=[" . __sh_str(((defined($p) ? $p : "DEF"))) . "]";
if (length((defined($p) ? "set" : q{})) ne 0) {  # line 93
    print "p-plus-set\n";
    $? = 0 << 8;
} else {
    print "p-plus-unset\n";
    $? = 0 << 8;
}
@__sh_args = ("ARG");  # line 97
$__sh_args_n = scalar(@__sh_args);
$q = ($__sh_args[0] // '');  # line 98
say "q(present): plus=[" . __sh_str(((defined($q) ? q{} : q{}))) . "] alt=[" . __sh_str(((defined($q) ? "ALT" : q{}))) . "] minus=[" . __sh_str(($q)) . "] def=[" . __sh_str(((defined($q) ? $q : "DEF"))) . "]";
if (length((defined($q) ? "set" : q{})) ne 0) {  # line 100
    print "q-plus-set\n";
    $? = 0 << 8;
} else {
    print "q-plus-unset\n";
    $? = 0 << 8;
}
if (defined $v) { $ENV{'v'} = $v; } else { delete $ENV{'v'}; }  # line 104
system('bash', '-c', q('eval' 'test' '${v+set}' && 'echo' 'eval-plus-set' || 'echo' 'eval-plus-unset'));
print "final v=[" . __sh_str(($v)) . "] e=[" . __sh_str(($e)) . "] u=[" . __sh_str((($u // ''))) . "]\n";  # line 106
$? = 0 << 8;

exit $? >> 8;
