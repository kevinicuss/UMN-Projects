#!/usr/bin/perl

# create input for DNA strings
print "please enter your first DNA string:\n ";

$DNA1 = <STDIN>;

print "Please enter your second DNA string:\n ";

$DNA2 = <STDIN>;

#Concatenate the strings together

$BDNA = $DNA1 . $DNA2;

#print output
print $BDNA, "\n";