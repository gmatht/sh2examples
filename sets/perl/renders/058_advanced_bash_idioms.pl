#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;
my $b;
my $c;
my $data_type;
my $dir_count;
my $file_count;
my $file_info;
my $host;
my $i;
my $j;
my $letter;
my $letters;
my $num;
my $numbers;
my $port;
my $result;
my $test_string;
my $user;
my $value;
my @letters;
my @matrix;
my @numbers;
my %matrix;

say join(' ', "=== Advanced Bash Idioms Examples ===");
say "";
say join(' ', "1. Nested loops with conditional logic and array manipulation:");
(@numbers = ("1", "2", "3", "4", "5"));
(@letters = ("a", "b", "c", "d", "e"));
for my $__loop_num (@numbers) {
    $num = $__loop_num;
    for my $__loop_letter (@letters) {
        $letter = $__loop_letter;
        if ((($num > 3) && ($letter != "c"))) {
            say join(' ', "  Number " . $num . " with letter " . $letter . " (filtered)");
        }
    }
}
say "";
say join(' ', "2. Function with nested case statements and parameter expansion:");
sub process_data {
    # TODO(unsupported): local
    # TODO(unsupported): local
    if (($data_type) =~ m{^(?:"string")$}) {
        if ((lc($value)) =~ m{^(?:"hello"|"hi")$}) {
            return "  Greeting detected: " . $value;
        } elsif ((lc($value)) =~ m{^(?:"bye"|"goodbye")$}) {
            return "  Farewell detected: " . $value;
        } elsif ((lc($value)) =~ m{^(?:.*)$}) {
            return "  Unknown string: " . $value;
        }
    } elsif (($data_type) =~ m{^(?:"number")$}) {
        if ((($value) eq ("~^[0-9]+\$"))) {
            if (system("let", "value % 2 == 0")) {
                return "  Even number: " . $value;
            } else {
                return "  Odd number: " . $value;
            }
        } else {
            return "  Invalid number: " . $value;
        }
    } elsif (($data_type) =~ m{^(?:.*)$}) {
        return "  Unknown data type: " . $data_type;
    }
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
say "";
say join(' ', "3. Complex conditional with command substitution and arithmetic:");
# TODO(unsupported): capture body stmt
$file_count = qx{};
# TODO(unsupported): capture body stmt
$dir_count = qx{};
if ((($file_count > 0) && ($dir_count > 1))) {
    if (system("let", "file_count > dir_count")) {
        say join(' ', "  More files (" . $file_count . ") than directories (" . $dir_count . ")");
    } else {
        if (system("let", "file_count == dir_count")) {
            say join(' ', "  Equal count: " . $file_count . " files and " . $dir_count . " directories");
        } else {
            say join(' ', "  More directories (" . $dir_count . ") than files (" . $file_count . ")");
        }
    }
} else {
    say join(' ', "  Insufficient items for comparison");
}
say "";
say join(' ', "4. Nested here-documents with parameter expansion:");
$user = "admin";
$host = "localhost";
$port = "22";
print "    SSH Configuration:\n    \$(cat <<'INNER'\n        User: \$user\n        Host: \$host\n        Port: \$port\n        Status: \$(ping -c 1 \$host >/dev/null 2>&1 && echo \"Online\" || echo \"Offline\")\nINNER\n    )\n";
say "";
say join(' ', "5. Array processing with nested loops and conditional logic:");
$matrix{"0,0"} = "1";
$matrix{"0,1"} = "2";
$matrix{"0,2"} = "3";
$matrix{"1,0"} = "4";
$matrix{"1,1"} = "5";
$matrix{"1,2"} = "6";
$matrix{"2,0"} = "7";
$matrix{"2,1"} = "8";
$matrix{"2,2"} = "9";
for my $__loop_i ("0", "1", "2") {
    $i = $__loop_i;
    for my $__loop_j ("0", "1", "2") {
        $j = $__loop_j;
        $value = $matrix["\$i,\$j"];
        if (($value > 5)) {
            print join(' ', "  [" . $value . "] ");
        } else {
            print join(' ', "  " . $value . " ");
        }
    }
    say "";
}
say "";
say join(' ', "6. Process substitution with nested commands and error handling:");
{
    say join(' ', "  First word: " . do { my $__t = $test_string; $__t =~ s{ .*?$}//; $__t });
    say join(' ', "  Last word: " . do { my $__t = $test_string; $__t =~ s{^.*? }//; $__t });
    say join(' ', "  Middle: " . do { my $__t = $test_string; $__t =~ s{^.* }//; $__t });
    say join(' ', "  Middle: " . do { my $__t = $test_string; $__t =~ s{ .*$}//; $__t });
    say join(' ', "  Uppercase: " . uc($test_string));
    say join(' ', "  Lowercase: " . lc($test_string));
    say join(' ', "  Capitalize: " . ucfirst($test_string));
    say "";
    say join(' ', "11. Complex arithmetic with nested expressions:");
    $a = "10";
    $b = "5";
    $c = "3";
    $result = ((($a + $b) * $c) - int((($a % $b)) / ($c)));
    say join(' ', "  Expression: (a + b) * c - (a % b) / c");
    say join(' ', "  Values: a=" . $a . ", b=" . $b . ", c=" . $c);
    say join(' ', "  Result: " . $result);
    if (system("let", "(a > b) && (b < c) || (a % 2 == 0)")) {
        say join(' ', "  Complex condition met: a > b AND (b < c OR a is even)");
    }
    say "";
    say join(' ', "12. Nested command substitution with error handling:");
    say join(' ', "  Current directory: " . qx{'pwd'});
    say join(' ', "  Parent directory: " . qx{'dirname' \$(qx\{'pwd'\})});
    say join(' ', "  Home directory: " . qx{'dirname' \$(qx\{'dirname' \\\$(qx\\\{'pwd'\\\})\})});
    # TODO(unsupported): capture body stmt
    $file_info = qx{};
    say join(' ', "  File info: " . $file_info);
    say "";
};
say join(' ', "=== Advanced Bash Idioms Examples Complete ===");
# 9 construct(s) lowered to TODO markers
