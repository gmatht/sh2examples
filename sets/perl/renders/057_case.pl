#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $filename;

say join(' ', "=== Basic Case Statement Example ===");
if (($ARGV[0]) =~ m{^(?:"start")$}) {
    say join(' ', "Starting the service...");
} elsif (($ARGV[0]) =~ m{^(?:"stop")$}) {
    say join(' ', "Stopping the service...");
} elsif (($ARGV[0]) =~ m{^(?:"restart")$}) {
    say join(' ', "Restarting the service...");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "Usage: " . $0 . " {start|stop|restart}");
    exit "1";
}
say join(' ', "=== Case Statement with Pattern Matching ===");
$filename = $ARGV[1];
if (($filename) =~ m{^(?:.*\.txt)$}) {
    say join(' ', "Processing text file: " . $filename);
} elsif (($filename) =~ m{^(?:.*\.sh)$}) {
    say join(' ', "Processing shell script: " . $filename);
} elsif (($filename) =~ m{^(?:.*\.py)$}) {
    say join(' ', "Processing Python file: " . $filename);
} elsif (($filename) =~ m{^(?:.*)$}) {
    say join(' ', "Unknown file type: " . $filename);
}
say join(' ', "=== Case Statement with Multiple Patterns ===");
if (($ARGV[2]) =~ m{^(?:"help"|"h"|"-h"|"--help")$}) {
    say join(' ', "Help information:");
    say join(' ', "  start  - Start the service");
    say join(' ', "  stop   - Stop the service");
    say join(' ', "  status - Show service status");
} elsif (($ARGV[2]) =~ m{^(?:"status"|"s"|"-s"|"--status")$}) {
    say join(' ', "Service status: Running");
} elsif (($ARGV[2]) =~ m{^(?:.*)$}) {
    say join(' ', "Unknown option: " . $ARGV[2]);
}
say join(' ', "=== Case Statement with Character Classes ===");
if (($ARGV[3]) =~ m{^(?:[0-9])$}) {
    say join(' ', "Single digit: " . $ARGV[3]);
} elsif (($ARGV[3]) =~ m{^(?:[a-z])$}) {
    say join(' ', "Lowercase letter: " . $ARGV[3]);
} elsif (($ARGV[3]) =~ m{^(?:[A-Z])$}) {
    say join(' ', "Uppercase letter: " . $ARGV[3]);
} elsif (($ARGV[3]) =~ m{^(?:[0-9][0-9])$}) {
    say join(' ', "Two digit number: " . $ARGV[3]);
} elsif (($ARGV[3]) =~ m{^(?:.*)$}) {
    say join(' ', "Other character: " . $ARGV[3]);
}
say join(' ', "=== Case Statement with Default Action ===");
if (($ARGV[4]) =~ m{^(?:"red")$}) {
    say join(' ', "Color is red");
} elsif (($ARGV[4]) =~ m{^(?:"green")$}) {
    say join(' ', "Color is green");
} elsif (($ARGV[4]) =~ m{^(?:"blue")$}) {
    say join(' ', "Color is blue");
}
say join(' ', "=== Case Statement with Commands ===");
if (($ARGV[5]) =~ m{^(?:"ls")$}) {
    system("ls", "-l", "-a");
} elsif (($ARGV[5]) =~ m{^(?:"date")$}) {
    system("date");
} elsif (($ARGV[5]) =~ m{^(?:"pwd")$}) {
    system("pwd");
} elsif (($ARGV[5]) =~ m{^(?:"whoami")$}) {
    system("whoami");
} elsif (($ARGV[5]) =~ m{^(?:.*)$}) {
    say join(' ', "Available commands: ls, date, pwd, whoami");
}
