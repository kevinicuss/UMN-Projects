#!/usr/bin/perl

##This show how to ask for input from the command line

# create input for DNA strings
print "please enter your DNA string:\n ";
$DNA1 = <STDIN>;

print "Please enter your second DNA string:\n ";
$DNA2 = <STDIN>;

chomp $DNA1;
chomp $DNA2;

print $DNA1 . $DNA2,"\n";



