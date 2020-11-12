#!/usr/bin/perl -w

#Determining the frequency of nucleotides a third method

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
$DNA2 = $DNA[1];

#while(my $line = <DNAFILE>) {
	chomp $DNA2;
	# $DNA = $line;


#close DNAFILE;

#$DNA = join('', @DNA);

#$DNA =~ s/\s//g;
#initialize count
$a = 0; $c = 0; $g = 0; $t = 0; $e = 0;
 # Use regular Expression "trick, and 5 while loops to find the count
while($DNA2 =~ /a/ig) {$a++} 
while($DNA2 =~ /c/ig) {$c++} 
while($DNA2 =~ /g/ig) {$g++} 
while($DNA2 =~ /t/ig) {$t++}
while($DNA2 =~ /[^acgt]/ig) {$e++}

print "A=$a C=$c G=$g T=$t errors=$e\n";


#now write outputfile

$outputfile = "countbase";

unless ( open(COUNTBASE, ">$outputfile") ){
	print "Cannot open file \"$outputfile\" to write to !!\n\n";
	exit;
}

print COUNTBASE "A=$a C=$c G=$g T=$t errors=$e\n";

close(COUNTBASE) ;

exit;