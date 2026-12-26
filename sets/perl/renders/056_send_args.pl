#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
system("bash", "examples/005_args.sh", "one");
system("bash", "examples/005_args.sh", "one", "two");
system("bash", "examples/005_args.sh", "one", "two", "three");
system("bash", "examples/005_args.sh", "1");
system("bash", "examples/005_args.sh", "1", "2", "3");
system("bash", "examples/005_args.sh", "1", "two", "3");
system("bash", "examples/005_args.sh", "A 'quoted' Sting");
system("bash", "examples/005_args.sh", "A 'quoted' Sting", "2", "3", "4", "5", "6");
say join(' ', "status: " . "ok");
