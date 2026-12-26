#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Warmup", "1");
qx{'echo' 'apple' | 'perl' '-ne' 'print "Fruit: \\\$_\\\\n"'};
say join(' ', "=== Example 1: Simple Perl one-liner ===");
system("perl", "-e", "print \"Hello from Perl!\\n\"");
print join(' ', "\n=== Example 2: Perl with arguments ===");
print "\n";
system("perl", "-e", "foreach \$arg (\@ARGV) { print \"Argument: \$arg\\n\" }", "first", "second", "third");
print join(' ', "\n=== Example 3: Perl processing shell variables ===");
print "\n";
$ENV{SHELL_VAR} = "Hello World";
system("perl", "-e", "print \"Shell variable: \$ENV{SHELL_VAR}\\n\"");
# TODO(unsupported): builtin export
system("perl", "-e", "print \"Shell variable: \$ENV{SHELL_VAR}\\n\"");
print join(' ', "\n=== Example 4: Perl reading from pipeline ===");
print "\n";
qx{'echo' '-e' 'apple\\\\nbanana\\\\ncherry' | 'perl' '-ne' 'chomp; print "Fruit: \\\$_\\\\n"'};
print join(' ', "\n=== Example 5: Perl script with here document ===");
print "\n";
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "use strict;\nuse warnings;\n\nmy \@numbers = (1, 2, 3, 4, 5);\nmy \$sum = 0;\n\nforeach my \$num (\@numbers) {\n    \$sum += \$num;\n    print \"Added \$num, sum is now \$sum\\n\";\n}\n\nprint \"Final sum: \$sum\\n\";\n";
        open(STDIN, "<", \$__hs) or die;
    system("perl");
        open(STDIN, "<&", $__sv0);
}
# 1 construct(s) lowered to TODO markers
