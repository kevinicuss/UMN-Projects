#!/usr/bin/perl
#Calculating the reverse complement of a strand of DNA

$DNA = 'ACGGGAGGACGGGAAAATTACTACGGCATTAGC';

print "Here is the starting DNA:\n\n";
print "$DNA\n\n";

$revcom = reverse $DNA;

$revcom =~ s/A/T/g; 
$revcom =~ s/T/A/g; 
$revcom =~ s/G/C/g;
$revcom =~ s/C/G/g;

print "$revcom\n";


print "Nope. Try Again:\n\n";

$revcom = reverse $DNA;

$revcom =~ tr/ACGTacgt/TGCAatgca/;

#print Reverse complement
print "Here is the reverse complement DNA:\n\n";

print "$revcom\n";

exit;