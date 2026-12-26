#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $count;
my $found;
my $lineno;
my $longline;
my $matched;

say join(' ', "== Basic grep parameters ==");
((qx{'echo' 'text with pattern' | 'grep' '-i' 'PATTERN'} && ((system("echo", "  -i match: OK")) == 0)) || ((system("echo", "  -i match: FAIL")) == 0));
# TODO(unsupported): capture body stmt
$count = qx{};
say join(' ', "  -v count: " . $count . " (expected 2)");
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  -c count: " . $matched . " (expected 2)");
say join(' ', "== Context parameters ==");
# TODO(unsupported): capture body stmt
qx{'echo' '-e' 'line1\\\\nline2\\\\nTARGET\\\\nline4\\\\nline5' | };
# TODO(unsupported): capture body stmt
say join(' ', "  -A 2 lines: " . qx{} . " (expected 3)");
# TODO(unsupported): capture body stmt
qx{'echo' '-e' 'line1\\\\nline2\\\\nTARGET\\\\nline4\\\\nline5' | };
# TODO(unsupported): capture body stmt
say join(' ', "  -B 2 lines: " . qx{} . " (expected 3)");
# TODO(unsupported): capture body stmt
qx{'echo' '-e' 'line1\\\\nline2\\\\nTARGET\\\\nline4\\\\nline5' | };
# TODO(unsupported): capture body stmt
say join(' ', "  -C 1 lines: " . qx{} . " (expected 3)");
say join(' ', "== File handling parameters ==");
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/grep_file.txt") or die;
    say join(' ', "content");
        open(STDOUT, ">&", $__sv1);
}
((((system("grep", "-c", "content", "/tmp/grep_file.txt")) == 0) && ((system("echo", "  -c file: OK")) == 0)) || ((system("echo", "  -c file: FAIL")) == 0));
((((system("grep", "-l", "content", "/tmp/grep_file.txt")) == 0) && ((system("echo", "  -l: found")) == 0)) || ((system("echo", "  -l: not found")) == 0));
((((system("grep", "-L", "nonexistent", "/tmp/grep_file.txt")) == 0) && ((system("echo", "  -L: not found (correct)")) == 0)) || ((system("echo", "  -L: found (wrong)")) == 0));
say join(' ', "== Output formatting parameters ==");
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  -o match: '" . $matched . "' (expected 'pattern')");
# TODO(unsupported): capture body stmt
$lineno = qx{};
say join(' ', "  -n line: " . $lineno . " (expected 1)");
say join(' ', "== Recursive parameters ==");
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(((system("mkdir", "-p", "/tmp/grep_sub")) == 0) && do {
    say join(' ', "subfile content");
});
# TODO(unsupported): capture body stmt
$found = qx{};
say join(' ', "  -r recursive: " . $found . " files matched (expected 1)");
# TODO(unsupported): rm -r
unlink "\"/tmp/grep_sub\"";
say join(' ', "== Line length parameters ==");
$longline = qx{'printf' 'a%.0s' '1' '2' '3' '4' '5' '6' '7' '8' '9' '10' '11' '12' '13' '14' '15' '16' '17' '18' '19' '20' '21' '22' '23' '24' '25' '26' '27' '28' '29' '30' '31' '32' '33' '34' '35' '36' '37' '38' '39' '40' '41' '42' '43' '44' '45' '46' '47' '48' '49' '50' '51' '52' '53' '54' '55' '56' '57' '58' '59' '60' '61' '62' '63' '64' '65' '66' '67' '68' '69' '70' '71' '72' '73' '74' '75' '76' '77' '78' '79' '80' '81' '82' '83' '84' '85' '86' '87' '88' '89' '90' '91' '92' '93' '94' '95' '96' '97' '98' '99' '100' '101' '102' '103' '104' '105' '106' '107' '108' '109' '110' '111' '112' '113' '114' '115' '116' '117' '118' '119' '120' '121' '122' '123' '124' '125' '126' '127' '128' '129' '130' '131' '132' '133' '134' '135' '136' '137' '138' '139' '140' '141' '142' '143' '144' '145' '146' '147' '148' '149' '150' '151' '152' '153' '154' '155' '156' '157' '158' '159' '160' '161' '162' '163' '164' '165' '166' '167' '168' '169' '170' '171' '172' '173' '174' '175' '176' '177' '178' '179' '180' '181' '182' '183' '184' '185' '186' '187' '188' '189' '190' '191' '192' '193' '194' '195' '196' '197' '198' '199' '200'};
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
((qx{'echo' \$(\$longline) | } && ((system("echo", "  -m 1 (long line): OK")) == 0)) || ((system("echo", "  -m 1 (long line): FAIL")) == 0));
say join(' ', "== Word-regexp and line-regexp parameters ==");
# TODO(unsupported): capture body stmt
qx{'echo' '-e' 'foo\\\\nfoobar\\\\nbar' | };
# TODO(unsupported): capture body stmt
say join(' ', "  -w word match lines: " . qx{} . " (expected 1)");
unlink "\"/tmp/grep_file.txt\"", "\"/tmp/grep_out.txt\"";
# 20 construct(s) lowered to TODO markers
