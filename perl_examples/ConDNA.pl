#!/usr/bin/perl
# Concatenating DNA

$DNA1 = 'ACGGGAGGACGGGAAAATTACTACGGCATTAGC';
$DNA2 = 'ATAGTGCCGTGAGAGTGATGTAGTA';

print "Here are the original DNA fragments:\n\n";

print $DNA1, "\n";
print $DNA2, "\n\n";

#Con Using String Interpolatoin

$DNA3 = "$DNA1$DNA2";

print "Here is the concatenation of the first two fragments (Version 1):\n\n";

print "$DNA3\n\n";

#Dot Operation

$DNA3 = $DNA1 . $DNA2;

print "Here is the concatenation of the first two fragments (version 2):\n\n";

print "$DNA3\n\n";

#NO Variable

print "Here is the concatenation of the first two fragments (Version 3):\n\n";
print $DNA1, $DNA2, "\n";

exit; 

