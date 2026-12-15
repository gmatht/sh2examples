#!/usr/bin/env perl
use strict;
use warnings;

system('bash', '-c', q{'echo' "#!/bin/sh
exec '$('echo' 'test')' --flag \\"\\$@\\"" > '/tmp/echo_hashbang_continuation_output.sh'});  # line 1

exit $? >> 8;
