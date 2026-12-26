#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
mkdir("\"project/src/main/java\"") unless -d "\"project/src/main/java\"";
mkdir("\"project/src/main/resources\"") unless -d "\"project/src/main/resources\"";
mkdir("\"project/src/test/java\"") unless -d "\"project/src/test/java\"";
mkdir("\"project/src/test/resources\"") unless -d "\"project/src/test/resources\"";
mkdir("\"project/docs/api\"") unless -d "\"project/docs/api\"";
mkdir("\"project/docs/user\"") unless -d "\"project/docs/user\"";
mkdir("\"project/build/classes\"") unless -d "\"project/build/classes\"";
mkdir("\"project/build/lib\"") unless -d "\"project/build/lib\"";
say join(' ', "Project structure created");
say join(' ', "done: " . (($? >> 8)));
