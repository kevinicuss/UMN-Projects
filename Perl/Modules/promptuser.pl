#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

print "Hello, Does your file exist: ";
my $file = <STDIN> ;
chomp $file;

checkfile($file);

sub checkfile{
	unless( -e $file) {
		print "This file does not exist.\n\n";
		exit;
	}
	unless(open(FILE, $file)) {
		print "Cannot open file.\n\n"
	}
	my @file = <FILE>;
	print "@file\n\n";

	close FILE;
}

