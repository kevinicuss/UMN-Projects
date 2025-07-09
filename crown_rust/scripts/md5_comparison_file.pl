#! /usr/bin/perl
use strict;
use warnings;

# bash cmd: perl md5_comparison_file.pl --home_in <md5_home.txt> --scratch_in <md5_scratch.txt> --out <diff_values.txt>

# This script will take 2 txt files containing a key and output column and compare the outputs when the same key is inputed from
# either document. If the output of the key is not found or is different in one of the documents the key will print to the output file.

# Kevin Propst
# August 30, 2021

use Getopt::Long();

my $usage = "\nUsage: $0 --home_in <md5_home_file> --scratch_in <md5_scratch_file>  --out <md5 diff outputfile> --help <help on usage of script>\n\n";

my ($home_in, $scratch_in, $out, $help);

Getopt::Long::GetOptions('home_in=s' => \$home_in,
						 'scratch_in=s' => \$scratch_in,
						 'out=s' => \$out,
                         'h|help' => \$help
                         );

if (defined($help)) {
    die $usage;
}

# Open md5 in files to modify and output to print to 

open (my $home_in_fh, "<", $home_in) or die ("Can't open $home_in\n\n");
open (my $scratch_in_fh, "<", $scratch_in) or die ("Can't open $scratch_in\n\n");
open (my $out_fh, ">", $out) or die ("Can't open $out\n\n");

# Make 2 different hash variables one that reads in the home file keys and pair them with the paired .fastq.gz file name
# Need to think of a way to to change regex to insert the objects into the first column as a key and second into the hash value 


#create variables for hashes 
my %home_hash;
my %scratch_hash;
my $home_key;
my $scratch_key;

#use while loops to separate the line based on tab and save the first group as $1 and second group as $2

while (my $home_line = <$home_in_fh>) {
	chomp $home_line;
	my @home_line = split(" ", $home_line);
	#print "@home_line\n";
    my $home_key = $home_line[0];
    my $home_value = $home_line[1];

    # print "$home_key\n";
    # print "$home_value\n";

    $home_hash{$home_key} = "$home_value";

    print "$home_hash{$home_key}\n"
}

while (my $scratch_line = <$scratch_in_fh>) {
 	my @scratch_line = split(" ", $scratch_line);
    my $scratch_key = $scratch_line[0];
    my $scratch_value = $scratch_line[1];

#     print "$scratch_key\t";
#     print "$scratch_value\n";

    $scratch_hash{$scratch_key} = $scratch_value;
}

# #Goes through each key and plugs it into each hash and then compares the outputs. If the 
foreach my $key (keys %home_hash){
	my $home_compare = $home_hash{$key};
	my $scratch_compare = $scratch_hash{$key};

	if ($home_compare = $scratch_compare){
		next;
		}else{
			print $out_fh "The value:$home_hash{$home_key}\n could not be found";
		}
	}


#close the FH
close $scratch_in_fh;
close $home_in_fh;
close $out_fh;
