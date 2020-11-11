#!/usr/bin/perl

#Frequency of nucleotides
print "Please type the filem=name of the DNA sequence data: ";

$dna_filename = <STDIN>;

#remove the newline from DNA file name 
chomp $dna_filename;

unless ( open(DNAFILE, $dna_filename) ) {
	print "Cannot open file \"dna_filename\"\n\n";
	exit;
}

# Read the DNA sequence data from the file, and store it in @DNA
@DNA = <DNAFILE>;

#close the file
close DNAFILE;

$DNA = join('', @DNA);

#remove white space
$DNA =~ s/\s//g;

#explode the DNA
@DNA = split( '', $DNA); 

#initialize count 
#Create scalars to hold numbers
$count_of_A = 0;
$count_of_C = 0;
$count_of_G = 0;
$count_of_T = 0;
$errors = 0;

# In loop, look at each base, determine which type it is, count
foreach $base (@DNA) {
	if ( $base eq 'A') {
		++$count_of_A;
	} elsif ( $base eq 'C') {
		++$count_of_C;
		} elsif ( $base eq 'G') {
			++$count_of_G;
			} elsif ( $base eq 'T') {
				++$count_of_T; 
	} else {
		print "!!!!!!!! Error - I Dont\'t recognize rgis base: $base\n";
		++$errors;
	}
}

#Print the results

print "A = $count_of_A\n";
print "C = $count_of_C\n";
print "G = $count_of_G\n";
print "T = $count_of_T\n";

exit;