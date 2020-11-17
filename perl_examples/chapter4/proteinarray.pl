#!/usr/bin/perl

# Filename of the file containing the protein sequence

$proteinfilename = 'NM_021964fragment.pep';

#open the file

open (PROTEINFILE, $proteinfilename);

#read the protein sequence from the file
#store it into an array variable

@protein = <PROTEINFILE>;

#print protein to screen

print @protein;

#close file

close PROTEINFILE;

exit;
