#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $cp_result;
my $d;
my $mkdir_result;
my $mv_result;
my $rm_result;
my $touch_result;

say join(' ', "=== File Manipulation Commands ===");
say join(' ', "=== cp command ===");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
say "";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "test_file.txt") or die;
    say join(' ', "test content");
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): capture body stmt
$cp_result = qx{};
say join(' ', "Copy result: " . $cp_result);
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    system("ls", "test_file.txt", "test_file_copy.txt", "test_file_moved.txt");
} || ((system("echo", "No test files found")) == 0));
say "";
say join(' ', "=== mv command ===");
# TODO(unsupported): capture body stmt
$mv_result = qx{};
say join(' ', "Move result: " . $mv_result);
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    system("ls", "test_file.txt", "test_file_copy.txt", "test_file_moved.txt");
} || ((system("echo", "No test files found")) == 0));
say "";
say join(' ', "=== rm command ===");
# TODO(unsupported): capture body stmt
$rm_result = qx{};
say join(' ', "Remove result: " . $rm_result);
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    system("ls", "test_file.txt", "test_file_copy.txt", "test_file_moved.txt");
} || ((system("echo", "No test files found")) == 0));
say "";
say join(' ', "=== mkdir command ===");
# TODO(unsupported): capture body stmt
$mkdir_result = qx{};
say join(' ', "Mkdir result: " . $mkdir_result);
open my $__fh, '>>', "\"test_dir/file\"";
close $__fh;
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    system("ls", "test_dir");
} || ((system("echo", "Directory not found")) == 0));
unlink "\"test_dir/file\"";
system("rmdir", "test_dir");
say "";
say join(' ', "=== touch command ===");
# TODO(unsupported): capture body stmt
$touch_result = qx{};
say join(' ', "Touch result: " . $touch_result);
say "";
unlink "\"test_file.txt\"", "\"test_file_copy.txt\"", "\"test_file_moved.txt\"";
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    # TODO(unsupported): rm -r
    unlink "\"test_dir\"";
} || ((system("true")) == 0));
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 18 construct(s) lowered to TODO markers
