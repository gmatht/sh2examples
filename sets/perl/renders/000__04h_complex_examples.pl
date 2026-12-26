#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $count;
my $d;
my $file;
my $files;
my $here_string_result;
my $nested_result;
my $perl_result;
my $process_result;
my $size;
my @files;

$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
say join(' ', "=== Complex Backtick Examples ===");
# TODO(unsupported): capture body stmt
$nested_result = qx{'echo' 'Three wells: '\$(qx\{\})};
say join(' ', "Nested backticks: " . $nested_result);
# TODO(unsupported): capture body stmt
$count = qx{};
say join(' ', "File count: " . $count);
if ((("root") eq ("root"))) {
    say join(' ', "Running as root");
} else {
    say join(' ', "Not running as root");
}
if (("Darwin") =~ m{^(?:Linux)$}) {
    say join(' ', "Running on Linux");
} elsif (("Darwin") =~ m{^(?:Darwin)$}) {
    say join(' ', "Running on macOS");
} elsif (("Darwin") =~ m{^(?:.*)$}) {
    say join(' ', "Running on other system");
}
sub get_file_size {
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "File " . $file . " has " . $size . " bytes");
}
get_file_size("000__01_file_directory_operations.sh");
# TODO(unsupported): capture body stmt
(@files = (qx{}));
say join(' ', "Shell scripts found: " . join(' ', scalar(@files)));
for my $__loop_file (@files) {
    $file = $__loop_file;
    say join(' ', "  - " . $file);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "file1.txt") or die;
    print join(' ', "apple\nbanana\ncherry");
    print "\n";
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "file2.txt") or die;
    print join(' ', "banana\ncherry\ndate");
    print "\n";
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): capture body stmt
$process_result = qx{};
say join(' ', "Process substitution result:");
say join(' ', $process_result);
# TODO(unsupported): capture body stmt
$here_string_result = qx{};
say join(' ', "Here string result: " . $here_string_result);
$perl_result = qx{'perl' '-e' 'print "Hello from Perl\\\\n"'};
say join(' ', "Perl result: " . $perl_result);
unlink "\"file1.txt\"", "\"file2.txt\"";
say join(' ', "=== Complex Backtick Examples Complete ===");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 8 construct(s) lowered to TODO markers
