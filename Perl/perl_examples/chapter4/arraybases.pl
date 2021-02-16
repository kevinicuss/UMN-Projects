#!/usr/bin/perl

# one way to declare an aray and minipulate arrays, initialized with 4 scalar values.

@bases = ('A', 'C', 'G', 'T');

# Now print each element of the array 
print "Here are the array elements:";
print "\nFirst element: ";
print $bases[0];
print "\nSecond element: ";
print $bases[1];
print "\nThird element: ";
print $bases[2];
print "\nfourth elements: ";
print $bases[3], "\n\n";

# You can also print the bases separated by spaces
print "\n\nHere are the array elements: ";
print "@bases \n\n";

#take element off end of array
$base1 = pop @bases;
print "Here's the element removed from the end: ";
print $base1,"\n\n";
print "Here's the remaining array of bases: ";
print "@bases \n";

#Take element off beginning of Array with shift command
$base2 = shift @bases;
print " Here's an element removed from the beginning: ";
print $base2, "\n\n";
print "Here's the remaining array of bases: ";
print "@bases \n\n";

#Put an element at the beginning of an array with unshift
unshift (@bases, $base1);
print "Here's the element taken from the end now at the beginning: ";
print "@bases \n\n";

# Put element at the end with push
push (@bases, $base2);
print "Here's the element from the beginning now at the end: ";
print "@bases\n\n";

# Reverse the array
@reverse = reverse @bases;
print "Here's the array in reverse: ";
print "@reverse\n\n";

#Length of array 
print "Here's the length of the array: ";
print scalar @bases, "\n\n";

# How to insert and element into any postion
splice ( @bases, 2, 0, 'X');
print "Here's the array with an element inserted after the second element: ";
print "@bases\n";

