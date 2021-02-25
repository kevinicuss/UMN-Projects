#!/usr/bin/perl
use strict;
use warnings;

#load Getopt
use Getopt::Std;

#define usage
my $usage = "\n$0 -i input_file -o output_file -h help\n"

# call options from the command line
our ($opt_i, $opt_o, $opt_h );
getopt("i:o:h") or die $usage;

if ((!(defined $opt_i)) or (!(defined $opt_o)) or (defined $opt_h){
	print $usage;
	exit;
}

#open input file
open($in_fh, "<",$opt_i) or die "cannot open input file";

open($out_fh, "<",$opt_o) or die "cannot open output file";

# read the first line of the header
my $line1 = <$in_fh>;
#print the line to screen
print "$line1\n";

#read through file one line at a time 
while (my $line = <$in_fh>){
	chomp $line;
	print $out_fh "$line\n";

#split elements of file into an array on tabs
#	my @split_line = split("\t", $line);

}

close $in_fh;
close $out_fh;