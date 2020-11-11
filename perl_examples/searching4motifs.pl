##!/usr/bin/perl -w

# Searching for motifs
# Ask the user for the filename of the file containing # the protein sequence data, and collect it from the keyboard
print "Please type the filename of the protein sequence data: ";
$proteinfilename = <STDIN>;
# Remove the newline from the protein filename
chomp $proteinfilename;
# open the file, or exit
unless ( open(PROTEINFILE, $proteinfilename) ){
	print "Cannot open file \$proteinfilename\"\n\n";
	exit;
}
#store into an array variable @protein
@protein = <PROTEINFILE>;

#Close file 

close PROTEINFILE;

# Put protein sequence into a single string.
$protein = join('', @protein);

#remove whitespace
$protein =~ s/\s//g;

# In Loop ask user for a motif, search for the motif, and report if found
#report if found
#exit if not
do { 
	print "Enter a motif to search for : ";
	$motif = <STDIN>;

	#remove newline from motif
	chomp $motif;

	#look for the motif
	if ($protein =~ /$motif/ ) {
		print  "I found it!\n\n";
		} else {
			print " I couldn\'t find it.\n\n";
			}

			# exit on an empty user input
	} until( $motif =~ /^\s*$/); 

	exit;