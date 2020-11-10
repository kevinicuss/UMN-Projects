#!/usr/bin/perl
#reading protein sequence from file

$proteinfilename = 'NM_021964fragment.pep';

# First we have to "open" the file, and associate
# a "filehandle" with it. We choose the filehandle
# PROTEINFILE for readability.

open (PROTEINFILE, $proteinfilename);

# Now we do the actual reading of the protein sequence data
#from the file,
#by using angle brackets < and > to get the input from the filehandle.
#We store the data in our variable $protein.

$protein = <PROTEINFILE>;

# Now that we've got our data, we can close the file.

close PROTEINFILE;

# Now that we've got our data, we can close the file.
print " Here is the protein:\n\n";
print $protein;

exit;