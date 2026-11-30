#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $s;
my $emp;
my $un;
my $x;
my $never;
my $ueq;
my $ecol;
my %s;

$s = ("set" // '');  # line 39
$emp = ("" // '');  # line 40
$un = ("temp" // '');  # line 41
do {  undef $un; delete $ENV{un};  # line 42
$? = 0 << 8; };
if (defined $un) { $ENV{'un'} = $un; } else { delete $ENV{'un'}; }  # line 44
system('bash', '-c', q('eval' 'test' '${un+set}' && 'echo' 'un-plus' || 'echo' 'un-no'));
if (defined $emp) { $ENV{'emp'} = $emp; } else { delete $ENV{'emp'}; }  # line 45
system('bash', '-c', q('eval' 'test' '${emp+set}' && 'echo' 'emp-plus' || 'echo' 'emp-no'));
if (defined $s) { $ENV{'s'} = $s; } else { delete $ENV{'s'}; }  # line 46
system('bash', '-c', q('eval' 'test' '${s+set}' && 'echo' 's-plus' || 'echo' 's-no'));
system('bash', '-c', q('eval' 'test' '${never+set}' && 'echo' 'never-plus' || 'echo' 'never-no'));  # line 47
say "eval: [" . __sh_str(((defined($un) ? q{} : q{}))) . "] [" . __sh_str(((defined($emp) ? q{} : q{}))) . "] [" . __sh_str(((defined($s) ? q{} : q{}))) . "] [" . __sh_str(((defined($never) ? q{} : q{}))) . "]";  # line 49
say "eval-dash: [" . __sh_str(((defined($un) ? $un : "D"))) . "] [" . __sh_str(((defined($emp) ? $emp : "D"))) . "] [" . __sh_str(((defined($s) ? $s : "D"))) . "] [" . __sh_str(((defined($never) ? $never : "D"))) . "]";  # line 50
say "eval-colon: [" . __sh_str((((defined($un) && length($un)) ? $un : "C"))) . "] [" . __sh_str((((defined($emp) && length($emp)) ? $emp : "C"))) . "] [" . __sh_str((((defined($s) && length($s)) ? $s : "C"))) . "] [" . __sh_str((((defined($never) && length($never)) ? $never : "C"))) . "]";  # line 51
$x = do { my $__cap = ''; { local *STDOUT; open(STDOUT, '>', \$__cap) or die "capture: $!\n";     my $__sh2_pf_bad1 = 0;  # line 56
    my $__sh2_pf_fl1;
    my @__sh2_pa1 = ((defined($un) ? "set" : q{}), (defined($emp) ? "set" : q{}), (defined($s) ? "set" : q{}), (defined($never) ? "set" : q{}));
my $__sh2_pa1_n = @__sh2_pa1 || 1;
my @__sh2_pa1_fl = (0);
my @__sh2_pa1_num = (0);
for (my $__sh2_pa1_v = 0; $__sh2_pa1_v < $__sh2_pa1_n; $__sh2_pa1_v++) {
    next unless $__sh2_pa1_num[$__sh2_pa1_v % 1];
    $__sh2_pf_fl1 = $__sh2_pa1_fl[$__sh2_pa1_v % 1];
    $__sh2_pa1[$__sh2_pa1_v] = ($__sh2_pf_fl1 ? (do {
    my ($__pf_s, $__pf_v, $__pf_bad, $__pf_msg) = ($__sh2_pa1[$__sh2_pa1_v], 0, 0, 'invalid number');
    my $__pf_t = $__pf_s;
    $__pf_t =~ s/\A[ \t\n]+//;
    if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<ip>[0-9a-fA-F]*)(?:\.(?<fp>[0-9a-fA-F]*))?(?:[pP](?<ex>[+-]?[0-9]+))?\z/s
        && (length($+{ip}) || (defined($+{fp}) && length($+{fp})))) {
        $__pf_v = hex($+{ip}) + ((defined($+{fp}) && length($+{fp})) ? hex($+{fp}) / 16 ** length($+{fp}) : 0);
        $__pf_v *= 2 ** $+{ex} if defined($+{ex}) && length($+{ex});
        $__pf_v = -$__pf_v if $+{sg} eq '-';
    } elsif ($__pf_t =~ /\A[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][+-]?[0-9]+)?\z/s) {
        $__pf_v = 0 + $__pf_t;
    } else {
        if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<dg>[0-9a-fA-F]*)/) {
            $__pf_v = hex($+{dg});
            $__pf_v = -$__pf_v if $+{sg} eq '-';
            $__pf_msg = 'invalid hex number';
        } elsif ($__pf_t =~ /\A(?<num>[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][+-]?[0-9]+)?)/) {
            $__pf_v = 0 + $+{num};
        }
        $__pf_bad = 1;
    }
    if ($__pf_bad) { print STDERR "printf: $__pf_s: $__pf_msg\n"; $__sh2_pf_bad1 = 1; }
    $__pf_v
}) : (do {
    my ($__pf_s, $__pf_v, $__pf_bad, $__pf_msg) = ($__sh2_pa1[$__sh2_pa1_v], 0, 0, 'invalid number');
    my $__pf_t = $__pf_s;
    $__pf_t =~ s/\A[ \t\n]+//;
    if ($__pf_t =~ /\A(?<sg>[+-]?)0[xX](?<dg>[0-9a-fA-F]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? hex($+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        if (length($+{rest}) || !length($+{dg})) { $__pf_bad = 1; $__pf_msg = 'invalid hex number'; }
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)0[bB](?<dg>[01]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? oct('0b' . $+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        $__pf_bad = 1 if length($+{rest}) || !length($+{dg});
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)0(?<dg>[0-7]*)(?<rest>.*)\z/s) {
        $__pf_v = length($+{dg}) ? oct('0' . $+{dg}) : 0;
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        if (length($+{rest})) { $__pf_bad = 1; $__pf_msg = 'invalid octal number'; }
    } elsif ($__pf_t =~ /\A(?<sg>[+-]?)(?<dg>[0-9]+)(?<rest>.*)\z/s) {
        $__pf_v = 0 + $+{dg};
        $__pf_v = -$__pf_v if $+{sg} eq '-';
        $__pf_bad = 1 if length($+{rest});
    } else {
        $__pf_bad = 1;
    }
    if ($__pf_bad) { print STDERR "printf: $__pf_s: $__pf_msg\n"; $__sh2_pf_bad1 = 1; }
    $__pf_v
}));
}
for (my $__sh2_pa1_i = 0; $__sh2_pa1_i < $__sh2_pa1_n; $__sh2_pa1_i += 1) {
    my $__sh2_pa1_have = ($__sh2_pa1_i + 1 > $__sh2_pa1_n) ? $__sh2_pa1_n - $__sh2_pa1_i : 1;
    my @__sh2_pa1_pad = $__sh2_pa1_have >= 1 ? () : map { $__sh2_pa1_num[$_] ? 0 : '' } ($__sh2_pa1_have .. 1 - 1);
    printf("%s|", @__sh2_pa1[$__sh2_pa1_i .. ($__sh2_pa1_i + 1 - 1 < $__sh2_pa1_n ? $__sh2_pa1_i + 1 - 1 : $__sh2_pa1_n - 1)], @__sh2_pa1_pad);
}
    $? = (($__sh2_pf_bad1 ? 1 : 0)) << 8;
;; } $__cap =~ s/\n+\z//; $__cap };
say "cmdsub=" . __sh_str(($x));  # line 57
$? = 0 << 8;
{
    my $__sh2_pcap = '';
    { local *STDOUT; open(STDOUT, '>', \$__sh2_pcap) or die "capture: $!\n";
        print("pipe:[" . __sh_str(((defined($un) ? "set" : q{}))) . "][" . __sh_str(((defined($emp) ? "set" : q{}))) . "][" . __sh_str(((defined($s) ? "set" : q{}))) . "][" . __sh_str(((defined($never) ? "set" : q{}))) . "]" . "\n");
        $? = 0 << 8;
    ; }
    my $__sh2_ptail = q{'cat'};
    open(my $__sh2_pfh, '|-', 'bash', '-c', $__sh2_ptail, $0) or die "sh2perl: pipe open failed: $!\n";
    print $__sh2_pfh $__sh2_pcap;
    close $__sh2_pfh;
}
{  # line 59
    local %ENV = %ENV;
    say "sub:[" . __sh_str(((defined($un) ? "set" : q{}))) . "][" . __sh_str(((defined($emp) ? "set" : q{}))) . "][" . __sh_str(((defined($s) ? "set" : q{}))) . "][" . __sh_str(((defined($never) ? "set" : q{}))) . "]";
    }
$ueq = ((defined($un) ? $un : ($un = "U")) // '');  # line 63
say "eval-eq=[" . __sh_str((($ueq // ''))) . "] un=[" . __sh_str(($un)) . "]";
$? = 0 << 8;
$ecol = (((defined($emp) && length($emp)) ? $emp : ($emp = "E")) // '');  # line 64
say "eval-ceq=[" . __sh_str((($ecol // ''))) . "] emp=[" . __sh_str(($emp)) . "]";
$? = 0 << 8;
say "final: [" . __sh_str(((defined($un) ? q{} : q{}))) . "] [" . __sh_str(((defined($emp) ? q{} : q{}))) . "] [" . __sh_str(((defined($s) ? q{} : q{}))) . "] [" . __sh_str(((defined($never) ? q{} : q{}))) . "]";  # line 65
$? = 0 << 8;

exit $? >> 8;
