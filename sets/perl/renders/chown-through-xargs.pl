#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
qx{'echo' '/tmp/chown_through_xargs_test' | 'xargs' '-0' '--no-run-if-empty' 'echo' 'chown' '-c' 'root:root' '--' '/tmp/chown_through_xargs_test'};
say join(' ', "status: " . "ok");
