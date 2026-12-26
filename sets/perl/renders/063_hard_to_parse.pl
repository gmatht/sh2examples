#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $a;
my $array;
my $array___index__;
my $b;
my $c;
my $counter;
my $d;
my $e;
my $f;
my $file;
my $g;
my $h;
my $i;
my $input_file;
my $j;
my $k;
my $l;
my $line;
my $m;
my $max_lines;
my $n;
my $output;
my $result;
my $value;
my $var;
my $x;
my $y;
my $z;
my $_array____;
my @array;
my @options;
my @prefix;
my %args;
my %matrix;
my %options;
my %prefix_;
my %result;

$result = (((int(((($a + $b) * ($c - $d))) / (($e % $f))) + ($g ** $h)) - ($i << $j)) | (($k & $l) ^ ($m | $n)));
$matrix{"0,0"} = (($x + $y) * $z);
$matrix{"1,1"} = $array["\${index}"];
$matrix{"2,2"} = @prefix;
$matrix{"3,3"} = scalar(@array);
$output = qx{'echo' 'Result: '\$(qx\{'echo' 'Nested: '\\\$(qx\\\{'echo' 'Deep: '\\\\\\\$(qx\\\\\\\{'echo' 'Level 4'\\\\\\\})\\\})\})};
say join(' ', ((($var // "") ne "") ? $var : "\${default:-\${fallback:-computed}}"));
say join(' ', ((($array___index__ // "") ne "") ? $array___index__ : "\${default[\@]:0:2}"));
say join(' ', join(' ', keys %prefix_));
# TODO(unsupported): capture body stmt
qx{ | 'grep' '-v' '^#' | 'sed' 's/^/  /'};
# TODO(unsupported): background
{
    # TODO(unsupported): subshell
    {
        system("sleep", "1");
        say join(' ', "Starting");
    };
};
# TODO(unsupported): background
{
    # TODO(unsupported): subshell
    {
        system("sleep", "2");
        say join(' ', "Processing");
    };
};
# TODO(unsupported): builtin wait
say join(' ', "All done");
if ((((($var) eq ("~^[0-9]+\$")) && ((system("let", "var > 0")) == 0)) && (-f ($file)))) {
    if (((($_array____) eq ("~\"value\"")) || ((system("let", "\${#array[\@]} > 5")) == 0))) {
        # TODO(unsupported): test shape ["\"$(echo \"", "$var\"", "|", "grep", "-q", "\"pattern\"", ")\""]
        if (0) {
            say join(' ', "Deeply nested condition met");
        }
    }
}
# TODO(unsupported): capture body stmt
if ((qx{}) =~ m{^(?:.*[0-9].*)$}) {
    if ((lc($var)) =~ m{^(?:.*pattern.*)$}) {
        say join(' ', "Double nested pattern");
    } elsif ((lc($var)) =~ m{^(?:.*)$}) {
        say join(' ', "Single nested pattern");
    }
} elsif ((qx{}) =~ m{^(?:.*)$}) {
    say join(' ', "No numbers");
}
sub complex_function {
    # TODO(unsupported): local
    # TODO(unsupported): local
    $i = "0";
    while (system("let", "i < \${#args[\@]}")) {
        if (($args{"i"}) =~ m{^(?:--.*)$}) {
            # TODO(unsupported): local
            # TODO(unsupported): local
            $options{"\"\$key\""} = $value;
            {
                $i = ($i += 2);
            };
        } elsif (($args{"i"}) =~ m{^(?:-.*)$}) {
            # TODO(unsupported): local
            $j = "0";
            while (system("let", "j < \${#flags}")) {
                $options{"\"\${flags:j:1}\""} = "true";
                {
                    $j = ($j++);
                };
            }
            {
                $i = ($i++);
            };
        } elsif (($args{"i"}) =~ m{^(?:.*)$}) {
            last;
        }
    }
    return "Processed " . join(' ', scalar(@options)) . " options";
}
{
    $i = ($i = 0);
    while (system("let", "i<\${#array[\@]}")) {
        {
            $j = ($j = 0);
            while (system("let", "j<\${#array[i][\@]}")) {
                if (system("let", "array[i][j] > threshold")) {
                    $result{"i"} = ( $result[$i] + $array[$i][$j] );
                }
                $j = ($j++);
            }
        };
        $i = ($i++);
    }
};
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        qx{'grep' '-v' '^#' \$(\$input_file) | 'head' '-n' \$(\$max_lines)};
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
# TODO(unsupported): builtin eval
# TODO(unsupported): capture body stmt
qx{ | 'wc' '-l'};
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        system("sort", "file1.txt");
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp2 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp2) or die;
        system("sort", "file2.txt");
            open(STDOUT, ">&", $__sv1);
    }
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(my $__sv2, ">&", \*STDERR) or die;
            open(STDOUT, ">", "comparison.txt") or die;
            open(STDERR, ">", "&1") or die;
        system("diff", $__ps_tmp1, $__ps_tmp2);
            open(STDOUT, ">&", $__sv1);
            open(STDERR, ">&", $__sv2);
    }
};
# TODO(unsupported): test shape ["-n", "\"$var\"", "-a", "-f", "\"$file\"", "-o", "-d", "\"$dir\""]
# TODO(unsupported): test shape ["\"$(wc -l < \"", "$file\")\"", "-gt", "10"]
# TODO(unsupported): test shape ["-n", "\"$var\"", "-a", "-f", "\"$file\"", "-o", "-d", "\"$dir\""]
# TODO(unsupported): test shape ["\"$(wc -l < \"", "$file\")\"", "-gt", "10"]
if ((0 && 0)) {
    say join(' ', "Complex test passed");
}
say join(' ', "a1x", "a1y", "a1z", "a2x", "a2y", "a2z", "a3x", "a3y", "a3z", "b1x", "b1y", "b1z", "b2x", "b2y", "b2z", "b3x", "b3y", "b3z", "c1x", "c1y", "c1z", "c2x", "c2y", "c2z", "c3x", "c3y", "c3z");
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = qx{'echo' 'UPPER: '\$(uc(\$var))};
        open(STDIN, "<", \$__hs) or die;
    system("tr", "[:upper:]", "[:lower:]");
        open(STDIN, "<&", $__sv0);
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
qx{ | 'sort' '-n' | };
# 25 construct(s) lowered to TODO markers
