#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $awk_result;
my $comm_result;
my $cut_result;
my $d;
my $diff_result;
my $file_content;
my $grep_result;
my $head_result;
my $line_count;
my $paste_result;
my $sed_result;
my $sort_result;
my $tail_result;
my $tr_result;
my $uniq_result;
my $word_count;
my $xargs_result;

say join(' ', "=== Text Processing Commands ===");
# TODO(unsupported): capture body stmt
$file_content = qx{};
say join(' ', "First 5 lines of this file:");
say join(' ', $file_content);
$grep_result = qx{'grep' '-n' 'echo' '000__04c_text_processing_commands.sh'};
say join(' ', "Lines containing 'echo':");
say join(' ', $grep_result);
# TODO(unsupported): capture body stmt
$sed_result = qx{};
say join(' ', "Sed result: " . $sed_result);
# TODO(unsupported): capture body stmt
$awk_result = qx{};
say join(' ', "Awk sum result: " . $awk_result);
# TODO(unsupported): capture body stmt
$sort_result = qx{};
say join(' ', "Sorted words:");
say join(' ', $sort_result);
# TODO(unsupported): capture body stmt
$uniq_result = qx{};
say join(' ', "Unique words:");
say join(' ', $uniq_result);
# TODO(unsupported): capture body stmt
$word_count = qx{};
# TODO(unsupported): capture body stmt
$line_count = qx{};
say join(' ', "Word count: " . $word_count);
say join(' ', "Line count: " . $line_count);
# TODO(unsupported): capture body stmt
$head_result = qx{};
say join(' ', "First 3 numbers: " . $head_result);
# TODO(unsupported): capture body stmt
$tail_result = qx{};
say join(' ', "Last 3 numbers: " . $tail_result);
# TODO(unsupported): capture body stmt
$cut_result = qx{};
say join(' ', "Second field: " . $cut_result);
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp1.txt") or die;
    print join(' ', "1\n2\n3");
    print "\n";
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp2.txt") or die;
    print join(' ', "a\nb\nc");
    print "\n";
        open(STDOUT, ">&", $__sv1);
}
$paste_result = qx{'paste' 'temp1.txt' 'temp2.txt'};
say join(' ', "Pasted columns:");
say join(' ', $paste_result);
unlink "\"temp1.txt\"", "\"temp2.txt\"";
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
$comm_result = qx{'comm' '-12' 'file1.txt' 'file2.txt'};
say join(' ', "Common lines:");
say join(' ', $comm_result);
$diff_result = qx{'diff' 'file1.txt' 'file2.txt'};
say join(' ', "File differences:");
say join(' ', $diff_result);
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
# TODO(unsupported): capture body stmt
$tr_result = qx{};
say join(' ', "Lowercase: " . $tr_result);
# TODO(unsupported): capture body stmt
$xargs_result = qx{};
say join(' ', "Xargs result:");
say join(' ', $xargs_result);
unlink "\"file1.txt\"", "\"file2.txt\"";
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
say join(' ', "=== Text Processing Commands Complete ===");
# 13 construct(s) lowered to TODO markers
