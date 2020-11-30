#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

print "Hello, Does your file exist: ";
my $file = <STDIN> ;
chomp $file;

checkfile1($file);

#will check if file exists 5 times and quit.
sub checkfile1{
 my ($file) = @_;
 print $file;

 for ( my $i = 5; $i > 0; --$i){
    unless( -e $file) {
        print "This file does not exist.\n\n";

        print "Hello, Does your file exist: ";

        my $file = <STDIN> ;
        chomp $file;

        }
    }
    unless(open(FILE, $file)) {
        print "Cannot open file.\n\n"
    }
    my @file = <FILE>;
    print "@file\n\n";

    close FILE;
}

