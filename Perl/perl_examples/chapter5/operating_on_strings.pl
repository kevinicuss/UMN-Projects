#!/usr/bin/perl -w

#Determining the frequency of nucleotides a different method

#Get the DNA Sequence data
print " Please type the filename of the DNA sequence data: ";

$dna_filename = <STDIN>;

chomp $dna_filename;

#does the file exist?
unless (-e $dna_filename){

	print "File \"$dna_filename\" doesn\'t seem to exist!!\n";
	exit;
}
# Can we open the file?
unless ( open(DNAFILE, $dna_filename) ) {
	print "Cannot open file \"$dna_filename\"\n\n";
	exit;
}
@DNA = <DNAFILE>;

close DNAFILE;

$DNA = join('', @DNA);

$DNA =~ s/\s//g;

#initialize count
$count_of_A = 0;
$count_of_C = 0;
$count_of_G = 0;
$count_of_T = 0;  
$errors = 0;

#in loop, look at each base, determine type, count

for ($position = 0; $position < length $DNA ; ++$position) {
	$base = substr($DNA, $position, 1);
	
	if ($base eq 'A') {
		++$count_of_A;
	}elsif ( $base eq 'C'){
		++$count_of_C;
	} elsif ($base eq 'G'){
		++$count_of_G;
	}elsif ( $base eq 'T'){
		++$count_of_T;
	}else{
		print " !!!!!!!! Error - I don\'t recognize this base: $base\n";
		++$errors;
	}
	}
	#print results
	print "A = $count_of_A\n"; 
	print "C = $count_of_C\n"; 
	print "G = $count_of_G\n"; 
	print "T = $count_of_T\n"; 
	print "errors = $errors\n";
exit;