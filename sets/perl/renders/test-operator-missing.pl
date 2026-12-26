#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): test flag -h
if (0) {
    $? = 0;
}
if ((-p ("/dev/null"))) {
    $? = 0;
}
if ((-b ("/dev/null"))) {
    $? = 0;
}
if ((-c ("/dev/null"))) {
    $? = 0;
}
if ((-g ("/dev/null"))) {
    $? = 0;
}
if ((-k ("/dev/null"))) {
    $? = 0;
}
if ((-u ("/dev/null"))) {
    $? = 0;
}
if ((-O ("/dev/null"))) {
    $? = 0;
}
if ((-G ("/dev/null"))) {
    $? = 0;
}
if ((-N ("/dev/null"))) {
    $? = 0;
}
# TODO(unsupported): test -nt
if (0) {
    $? = 0;
}
# TODO(unsupported): test -ot
if (0) {
    $? = 0;
}
# TODO(unsupported): test -ef
if (0) {
    $? = 0;
}
if (1) {
    $? = 0;
}
if (1) {
    $? = 0;
}
printf("parsed OK\n", );
say join(' ', "status: " . "ok");
# 4 construct(s) lowered to TODO markers
