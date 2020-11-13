#!/usr/bin/perl -w

#create input for DNA file

print "Enter DNA file name: ";
$dnafilename = <STDIN>;
chomp $dnafilename;

#open file
unless (open(DNAFILE, $dnafilename)) {
	print "Cannot open file \"$dnafilename\"\n\n";
}

#store into an array
@DNA = <DNAFILE>;

#close file
close DNAFILE;

#join array components into a single string
$DNA = join( '', @DNA);

#Remove whitespace
$DNA =~ s/\s//g;


#split to have loop look at individual elements

@DNA = split( '', $DNA);

#initialize counts

$totgc = 0;
$notgc = 0;
$dnalen = length($DNA);

#make loop
foreach $base (@DNA) {
	if ($base eq "G") {
		++$totgc;
	}elsif($base eq "C") {
		++$totgc;
	}else {
		++$notgc;
	}
}

#print results
print $totgc, "\n\n";
print $notgc, "\n\n";
print $dnalen, "\n\n";
print $totgc/$dnalen, "\n\n";
