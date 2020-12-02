#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

#Declare and initialize Variables
my @file_data = (  );
my $dna = '';

#read the contents of the "sample.dna"
@file_data = get_file_data("sample.dna");
print @file_data,"\n\n";

#Extract the sequence data from the contents of the file "sample.dna"
$dna = extract_sequence_from_fasta_data(@file_data);

#print the sequence in lines 25 characters long
print_sequence($dna, 25);

exit;