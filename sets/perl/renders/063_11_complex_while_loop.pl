#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $counter;
my $input_file;
my $line;
my $max_lines;

$input_file = qx{'mktemp'};
$max_lines = "3";
$counter = "0";
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", $input_file) or die;
    printf("# comment\nhas \$(sub) here\nplain line\n\${param} line\n", );
        open(STDOUT, ">&", $__sv1);
}
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        qx{'grep' '-v' '^#' \$(\$input_file) | 'head' '-n' '3'};
            open(STDOUT, ">&", $__sv1);
    }
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $__ps_tmp0) or die;
        while (do {
    $? = 0;
    ((((system("read", "-r", "line")) == 0) && (($line) ne "")) && ((system("let", "counter < max_lines")) == 0));
}) {
            if ((($line) =~ m{^~\^[[:space:]].*#$})) {
                next;
            }
            if (($line) =~ m{^(?:.*\$\(.*\).*)$}) {
                say join(' ', "Contains command substitution: " . $line);
            } elsif (($line) =~ m{^(?:.*\$\\{[^\}].*\\}.*)$}) {
                say join(' ', "Contains parameter expansion: " . $line);
            } elsif (($line) =~ m{^(?:.*\$\(\(.*\)\).*)$}) {
                say join(' ', "Contains arithmetic expansion: " . $line);
            }
            {
                $counter = ($counter++);
            };
        }
            open(STDIN, "<&", $__sv0);
    }
};
unlink "\$input_file";
# 1 construct(s) lowered to TODO markers
