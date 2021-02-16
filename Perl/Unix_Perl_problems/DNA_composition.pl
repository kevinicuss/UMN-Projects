#!/usr/bin/perl -w



#This code take an input from the cmd line and tells you the total number of each base pair,
# percent of each base pair, and the GC content of the DNA

use strict; 

# Setup a USAGE for no input to command line
my ($USAGE) = "$0 DNA\n\n";

unless (@ARGV){
	print $USAGE;
	exit;
}

#read in command line sequence perl DNA_compistion.pl Dna 
my ($seq) = $ARGV[0];

print("$seq\n\n");

# Take Length of sequence
my $length = length $seq;
print("$length\n\n");


# count the total number of each base pair 
my $tot_c = ($seq =~ tr/C//);
my $tot_a = ($seq =~ tr/A//);
my $tot_g = ($seq =~ tr/G//);
my $tot_t = ($seq =~ tr/T//);

# print out the total number of each base pair
print("$tot_c\n\n");
print("$tot_a\n\n");
print("$tot_g\n\n");
print("$tot_t\n\n");

# percentage of each base pair
my $frac_a = ($tot_a/$length * 100);  
my $frac_c = ($tot_c/$length * 100);
my $frac_g = ($tot_g/$length * 100);
my $frac_t = ($tot_t/$length * 100);

# print the percent of each basepair
print ("$frac_a\n\n");
print ("$frac_c\n\n");
print ("$frac_g\n\n");
print ("$frac_t\n\n");

#GC content of DNA
my $tot_gc = $seq =~ tr/GC//;
print("$tot_gc\n\n");

my $gc_percent = ($tot_gc/$length *100);

print("$gc_percent\n\n");