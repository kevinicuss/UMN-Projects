#!/usr/bin/perl -w
#Transcribing DNA into RNA

#The DNA 
$DNA = 'ACGGGAGGACGGGAAAATTACTACGGCATTAGC';

print "Here is the starting DNA :\n\n";

print "$DNA\n\n";

# transcribe DNA to RNA 

$RNA = $DNA;

$RNA =~ s/T/U/g;

#print RNA onto screen
print "Here is the result of transcribing the DNA to RNA:\n\n";

print "$RNA\n";

exit;
