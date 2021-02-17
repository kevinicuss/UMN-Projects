#!/usr/bin/perl
use strict;
use warnings;

print "Please enter your first string of DNA: \n\n";

my $DNA1file = <STDIN>;
chomp $DNA1file;
open (DNA1FILE, $DNA1file);

my $DNA1 = <DNA1FILE>;
close DNA1FILE;

print "\U$DNA1\n\n";


print "Please enter your second string of DNA: \n\n";

my $DNA2file = <STDIN>;
chomp $DNA2file;
open (DNA2FILE, $DNA2file);

my $DNA2 = <DNA2FILE>;
close DNA2FILE;

print "\n\n\U$DNA2\n\n";