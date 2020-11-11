#!/usr/bin/perl
# Reading protein sequence data from a file

$proteinfilename = 'NM_021964fragment.pep';

#open file, if open fails print error message and exit.

unless (open(PROTEINFILE, $proteinfilename)) {
	print "Could not open file $proteinfilename!\n";
	exit;
}
while ($protein = <PROTEINFILE>) {
	print "#### Here is the next line of the file:\n";
	print $protein;
}

#close the file

close PROTEINFILE;

exit;