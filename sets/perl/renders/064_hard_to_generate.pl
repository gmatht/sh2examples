#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $__ps_tmp3;
my $__ps_tmp4;
my $__ps_tmp5;
my $basename;
my $extension;
my $file;
my $filename;
my $home;
my $i;
my $input;
my $j;
my $message;
my $name;
my $numbers;
my $result;
my $sanitized;
my $shell;
my $uid;
my $uppercase;
my $user;
my @first_half;
my @last_half;
my @middle;
my @numbers;
my %config;

{
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        {
            # TODO(unsupported): capture body stmt
            $__ps_tmp0 = qx{};
            {
                    open(my $__sv1, ">&", \*STDOUT) or die;
                    open(STDOUT, ">", $__ps_tmp0) or die;
                qx{'grep' '-v' '^#' '/etc/passwd' | 'cut' '-d' ':' '-f' '1'};
                    open(STDOUT, ">&", $__sv1);
            }
            system("sort", $__ps_tmp0);
        };
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp3 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp3) or die;
        {
            # TODO(unsupported): capture body stmt
            $__ps_tmp2 = qx{};
            {
                    open(my $__sv1, ">&", \*STDOUT) or die;
                    open(STDOUT, ">", $__ps_tmp2) or die;
                qx{'grep' '-v' '^#' '/etc/group' | 'cut' '-d' ':' '-f' '1'};
                    open(STDOUT, ">&", $__sv1);
            }
            system("sort", $__ps_tmp2);
        };
            open(STDOUT, ">&", $__sv1);
    }
    system("diff", $__ps_tmp1, $__ps_tmp3);
};
say join(' ', "Files: ", "file_a_1..10.txt", "file_a_1..10.log", "file_a_1..10.dat", "file_a_20.txt", "file_a_20.log", "file_a_20.dat", "file_a_30..40.txt", "file_a_30..40.log", "file_a_30..40.dat", "file_b_1..10.txt", "file_b_1..10.log", "file_b_1..10.dat", "file_b_20.txt", "file_b_20.log", "file_b_20.dat", "file_b_30..40.txt", "file_b_30..40.log", "file_b_30..40.dat", "file_c_1..10.txt", "file_c_1..10.log", "file_c_1..10.dat", "file_c_20.txt", "file_c_20.log", "file_c_20.dat", "file_c_30..40.txt", "file_c_30..40.log", "file_c_30..40.dat", "file_d_1..10.txt", "file_d_1..10.log", "file_d_1..10.dat", "file_d_20.txt", "file_d_20.log", "file_d_20.dat", "file_d_30..40.txt", "file_d_30..40.log", "file_d_30..40.dat", "file_e_1..10.txt", "file_e_1..10.log", "file_e_1..10.dat", "file_e_20.txt", "file_e_20.log", "file_e_20.dat", "file_e_30..40.txt", "file_e_30..40.log", "file_e_30..40.dat", "file_f_1..10.txt", "file_f_1..10.log", "file_f_1..10.dat", "file_f_20.txt", "file_f_20.log", "file_f_20.dat", "file_f_30..40.txt", "file_f_30..40.log", "file_f_30..40.dat", "file_g_1..10.txt", "file_g_1..10.log", "file_g_1..10.dat", "file_g_20.txt", "file_g_20.log", "file_g_20.dat", "file_g_30..40.txt", "file_g_30..40.log", "file_g_30..40.dat", "file_h_1..10.txt", "file_h_1..10.log", "file_h_1..10.dat", "file_h_20.txt", "file_h_20.log", "file_h_20.dat", "file_h_30..40.txt", "file_h_30..40.log", "file_h_30..40.dat", "file_i_1..10.txt", "file_i_1..10.log", "file_i_1..10.dat", "file_i_20.txt", "file_i_20.log", "file_i_20.dat", "file_i_30..40.txt", "file_i_30..40.log", "file_i_30..40.dat", "file_j_1..10.txt", "file_j_1..10.log", "file_j_1..10.dat", "file_j_20.txt", "file_j_20.log", "file_j_20.dat", "file_j_30..40.txt", "file_j_30..40.log", "file_j_30..40.dat", "file_k_1..10.txt", "file_k_1..10.log", "file_k_1..10.dat", "file_k_20.txt", "file_k_20.log", "file_k_20.dat", "file_k_30..40.txt", "file_k_30..40.log", "file_k_30..40.dat", "file_l_1..10.txt", "file_l_1..10.log", "file_l_1..10.dat", "file_l_20.txt", "file_l_20.log", "file_l_20.dat", "file_l_30..40.txt", "file_l_30..40.log", "file_l_30..40.dat", "file_m_1..10.txt", "file_m_1..10.log", "file_m_1..10.dat", "file_m_20.txt", "file_m_20.log", "file_m_20.dat", "file_m_30..40.txt", "file_m_30..40.log", "file_m_30..40.dat", "file_n_1..10.txt", "file_n_1..10.log", "file_n_1..10.dat", "file_n_20.txt", "file_n_20.log", "file_n_20.dat", "file_n_30..40.txt", "file_n_30..40.log", "file_n_30..40.dat", "file_o_1..10.txt", "file_o_1..10.log", "file_o_1..10.dat", "file_o_20.txt", "file_o_20.log", "file_o_20.dat", "file_o_30..40.txt", "file_o_30..40.log", "file_o_30..40.dat", "file_p_1..10.txt", "file_p_1..10.log", "file_p_1..10.dat", "file_p_20.txt", "file_p_20.log", "file_p_20.dat", "file_p_30..40.txt", "file_p_30..40.log", "file_p_30..40.dat", "file_q_1..10.txt", "file_q_1..10.log", "file_q_1..10.dat", "file_q_20.txt", "file_q_20.log", "file_q_20.dat", "file_q_30..40.txt", "file_q_30..40.log", "file_q_30..40.dat", "file_r_1..10.txt", "file_r_1..10.log", "file_r_1..10.dat", "file_r_20.txt", "file_r_20.log", "file_r_20.dat", "file_r_30..40.txt", "file_r_30..40.log", "file_r_30..40.dat", "file_s_1..10.txt", "file_s_1..10.log", "file_s_1..10.dat", "file_s_20.txt", "file_s_20.log", "file_s_20.dat", "file_s_30..40.txt", "file_s_30..40.log", "file_s_30..40.dat", "file_t_1..10.txt", "file_t_1..10.log", "file_t_1..10.dat", "file_t_20.txt", "file_t_20.log", "file_t_20.dat", "file_t_30..40.txt", "file_t_30..40.log", "file_t_30..40.dat", "file_u_1..10.txt", "file_u_1..10.log", "file_u_1..10.dat", "file_u_20.txt", "file_u_20.log", "file_u_20.dat", "file_u_30..40.txt", "file_u_30..40.log", "file_u_30..40.dat", "file_v_1..10.txt", "file_v_1..10.log", "file_v_1..10.dat", "file_v_20.txt", "file_v_20.log", "file_v_20.dat", "file_v_30..40.txt", "file_v_30..40.log", "file_v_30..40.dat", "file_w_1..10.txt", "file_w_1..10.log", "file_w_1..10.dat", "file_w_20.txt", "file_w_20.log", "file_w_20.dat", "file_w_30..40.txt", "file_w_30..40.log", "file_w_30..40.dat", "file_x_1..10.txt", "file_x_1..10.log", "file_x_1..10.dat", "file_x_20.txt", "file_x_20.log", "file_x_20.dat", "file_x_30..40.txt", "file_x_30..40.log", "file_x_30..40.dat", "file_y_1..10.txt", "file_y_1..10.log", "file_y_1..10.dat", "file_y_20.txt", "file_y_20.log", "file_y_20.dat", "file_y_30..40.txt", "file_y_30..40.log", "file_y_30..40.dat", "file_z_1..10.txt", "file_z_1..10.log", "file_z_1..10.dat", "file_z_20.txt", "file_z_20.log", "file_z_20.dat", "file_z_30..40.txt", "file_z_30..40.log", "file_z_30..40.dat");
$name = "John Doe";
say join(' ', "Hello " . "John_Doe");
say join(' ', "Length: " . "8");
say join(' ', "First: " . join(' ', "John"));
say join(' ', "Last: " . join(' ', substr($name, " -3")));
# TODO(unsupported): shopt
1;
# TODO(unsupported): shopt
1;
if (($ARGV[0]) =~ m{^(?:[a-z].*)$}) {
    say join(' ', "Lowercase start");
} elsif (($ARGV[0]) =~ m{^(?:[A-Z].*)$}) {
    say join(' ', "Uppercase start");
} elsif (($ARGV[0]) =~ m{^(?:[0-9].*)$}) {
    say join(' ', "Number start");
} elsif (($ARGV[0]) =~ m{^(?:.)$}) {
    say join(' ', "Single character");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "Something else");
}
$i = 2;
$j = ($i++ + ++$i);
say join(' ', "i=" . $i . ", j=" . $j);
$config{"\"user\""} = "admin";
$config{"\"host\""} = "localhost";
$config{"\"port\""} = "8080";
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "User: \$USER\nHost: \${HOSTNAME:-localhost}\nPath: \$PWD\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDOUT, ">", "config.txt") or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
        open(STDOUT, ">&", $__sv1);
}
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp4 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp4) or die;
        qx{'cut' '-d' ':' '-f' '1' '/etc/passwd' | 'sort'};
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp5 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp5) or die;
        qx{'cut' '-d' ':' '-f' '3' '/etc/passwd' | 'sort' '-n'};
            open(STDOUT, ">&", $__sv1);
    }
    qx{'paste' \$__ps_tmp4 \$__ps_tmp5 | 'head' '-10'};
};
# TODO(unsupported): test shape ["\"$2\"", "==\"test\"", "-o", "\"$2\"", "==\"debug\""]
# TODO(unsupported): test shape ["\"$2\"", "==\"test\"", "-o", "\"$2\"", "==\"debug\""]
if (((($ARGV[0]) eq ("~^[0-9]+\$")) && 0)) {
    say join(' ', "Valid input");
}
mkdir("\"project/src/main/java\"") unless -d "\"project/src/main/java\"";
mkdir("\"project/src/main/resources\"") unless -d "\"project/src/main/resources\"";
mkdir("\"project/src/test/java\"") unless -d "\"project/src/test/java\"";
mkdir("\"project/src/test/resources\"") unless -d "\"project/src/test/resources\"";
mkdir("\"project/docs/api\"") unless -d "\"project/docs/api\"";
mkdir("\"project/docs/user\"") unless -d "\"project/docs/user\"";
mkdir("\"project/build/classes\"") unless -d "\"project/build/classes\"";
mkdir("\"project/build/lib\"") unless -d "\"project/build/lib\"";
$filename = "my_file.txt";
$basename = do { my $__t = $filename; $__t =~ s{\..*$}//; $__t };
$extension = do { my $__t = $filename; $__t =~ s{^.*?\.}//; $__t };
$uppercase = "MY_FILE.TXT";
$result = qx{'echo' \$(( qx\{wc -l < /etc/passwd\} + qx\{wc -l < /etc/group\} ))};
# TODO(unsupported): capture body stmt
qx{'grep' '-v' '^#' '/etc/passwd' | 'cut' '-d' ':' '-f' '1,3' | 'sort' '-t' ':' '-k' '2' '-n' | };
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/etc/passwd") or die;
    while (system("read", "-r", "user", "pass", "uid", "gid", "info", "home", "shell")) {
        if ((($uid > 1000) && (($shell) ne ("/bin/false")))) {
            if ((($home) eq ("~^/home/"))) {
                say join(' ', "User: " . $user . " (UID: " . $uid . ") - " . $home);
            }
        }
    }
        open(STDIN, "<&", $__sv0);
}
(@numbers = ("1", "2", "3", "4", "5", "6", "7", "8", "9", "10"));
(@middle = (join(' ', substr($numbers, "3", "4"))));
(@first_half = (join(' ', substr($numbers, "0", "5"))));
(@last_half = (join(' ', substr($numbers, "5"))));
for my $__loop_file ("\x{1}SH2GLOB\x{1}*.txt", "\x{1}SH2GLOB\x{1}*.log", "\x{1}SH2GLOB\x{1}*.dat") {
    $file = $__loop_file;
    if (($file) =~ m{^(?:.*\.txt|.*\.log)$}) {
        say join(' ', "Text file: " . $file);
    } elsif (($file) =~ m{^(?:.*\.dat)$}) {
        say join(' ', "Data file: " . $file);
    } elsif (($file) =~ m{^(?:.*)$}) {
        say join(' ', "Other file: " . $file);
    }
}
# TODO(unsupported): subshell
{
    # TODO(unsupported): builtin export
    # TODO(unsupported): builtin export
    # TODO(unsupported): subshell
    {
        # TODO(unsupported): builtin unset
        say join(' ', "Inner: LOG_LEVEL=" . $ENV{LOG_LEVEL} . ", DEBUG=" . ((($ENV{DEBUG} // "") ne "") ? $ENV{DEBUG} : "unset"));
    };
    say join(' ', "Outer: LOG_LEVEL=" . $ENV{LOG_LEVEL} . ", DEBUG=" . $ENV{DEBUG});
};
$message = "Hello " . ((($ENV{USER} // "") ne "") ? $ENV{USER} : "guest") . " from " . ((($ENV{HOSTNAME} // "") ne "") ? $ENV{HOSTNAME} : "localhost");
say join(' ', $message);
# TODO(unsupported): builtin trap
# TODO(unsupported): builtin trap
$input = ((($ARGV[0] // "") ne "") ? $ARGV[0] : "default_value");
$sanitized = do { my $__t = $input; $__t =~ s{[^a-zA-Z0-9]}{_}g; $__t };
$uppercase = uc($sanitized);
say join(' ', "Input: '" . $input . "' -> Sanitized: '" . $sanitized . "' -> Uppercase: '" . $uppercase . "'");
(((-f ($ARGV[0])) && ((system("echo", "File exists")) == 0)) || ((system("echo", "File not found")) == 0));
((((-d ($ARGV[1])) && ((system("cd", $ARGV[1])) == 0)) && ((system("pwd")) == 0)) || ((system("echo", "Directory not accessible")) == 0));
say join(' ', "Script completed successfully!");
# 18 construct(s) lowered to TODO markers
