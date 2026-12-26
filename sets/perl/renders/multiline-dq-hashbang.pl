#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "#!/bin/sh\nexec 'command' --option \"\$\@\"");
