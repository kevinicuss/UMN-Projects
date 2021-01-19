#!/usr/bin/perl
use strict;
use warnings;

# Declare and initialize variables
my $annotation = '';
my $filename = 'variants.vcf';
chomp $filename;
my $outputfile = "count_variant.vcf";



my @filedata = file_data($filename);

# join into one string to be fed into while loop one line at a time to save memory space
my $newdata = join('', @filedata);

open( NEW, ">$outputfile");


while (my $line = $newdata) {
	if ( $line =~ /^##.*$/) {
		next;
	}else{
		print "$line\n\n"
	}
} 
#open( NEW, ">$outputfile");

#while (my $line = @filedata){

#}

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