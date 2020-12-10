#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo
   # see Chapter 6 about this module

# Declare and initialize variables
my $annotation = '';
my $filename = 'Puccinia_graminis_tritici_21-0.gff3';
print "$filename\n\n";

#make each line an indiv part of an array
my @filedata = file_data($filename);

#feed each line through the if statements to pullout the lines that contain the CDS string
foreach my $line (@filedata) {
	if ($line =~ /^\s* $/ ) {
		next;
	}elsif ($line =~ /mRNA/ig){
		next;
	}elsif ($line =~ /exon/ig){
		next;
	}elsif ($line =~ /gene/ig){
		next;
	}elsif ($line =~ /tRNA/ig){
		}else{
			print "$line\n\n"
		}
	}

#Subroutine to open file	
sub file_data {

    my($filename) = @_;

    use strict;
    use warnings;

# Initialize variables
    my @filedata = (  );

    unless( open(GET_FILE_DATA, $filename) ) {
    	print STDERR "Cannot open file \"$filename\"\n\n";
        exit;
    }

    @filedata = <GET_FILE_DATA>;

    close GET_FILE_DATA;

    return @filedata;
}