#!/usr/bin/perl -w
#Concatenating DNA

#Store two DNA fragments into two variables called $DNA1 and $DNA2

$DNA1 = 'ACGGGAGGACGGGAAAATTACTACGGCATTAGC';
$DNA2 = 'ATAGTGCCGTGAGAGTGATGTAGTA';

print $DNA1, "\n";
print $DNA2, "\n\n";

#Concatenate the DNA fragments into a third variable and print them
# using " String inerpolation"
$DNA3 = "$DNA1$DNA2";
print "Here is the concatenation of the first two fragments(version1):\n\n";
print "$DNA3\n\n";

#Dot Operation
$DNA3 = $DNA1 . $DNA2;
print "Here is the concatenation of the first two fragments (version 2):\n\n";
print "$DNA3\n\n";

#No $DNA3 Variable
print " Here is the concatenation of the first two fragments (version3): \n\n";
print $DNA1, $DNA2, "\n";
