#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my $user;
my $pass;
my $uid;
my $gid;
my $info;
my $home;
my $shell;

{
    open(my $__sh2_is0, '<&', \*STDIN);
    open(STDIN, '<', "/etc/passwd") or die "Cannot read input: $!\n";
    my $__sh_loop_rc0 = 0;
    while (do { my $__rd = <STDIN>; if (defined $__rd) { chomp $__rd; ($user, $pass, $uid, $gid, $info, $home, $shell) = split(/[:]/, $__rd, 7); 1 } else { 0 } }) {
        if ((int(__sh_num(($uid // ''))) > int(1000) && ($shell // '') ne "/bin/false")) {
            $CHILD_ERROR = ((__sh_str(($home // '')) =~ '^/home/')) ? 0 : 1;
            if ((__sh_str(($home // '')) =~ '^/home/')) {
                say "User: " . __sh_str((($user // ''))) . " (UID: " . __sh_str((($uid // ''))) . ") - " . __sh_str((($home // '')));
                $? = 0 << 8; $CHILD_ERROR = $? >> 8;
            } else {
                $? = 0 << 8; $CHILD_ERROR = $? >> 8;
            }
        } else {
            $? = 0 << 8; $CHILD_ERROR = $? >> 8;
        }
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8; $CHILD_ERROR = $? >> 8;
if ($__sh2_is0) { open(STDIN, '<&', $__sh2_is0); close($__sh2_is0); }
}

exit $? >> 8;
