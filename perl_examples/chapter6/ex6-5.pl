#!/usr/bin/perl -w

print "Hello please input your filname below: ";

$filename = <STDIN>;
chomp $filename;

unless (-e $filename){

print "File \"$filename\" does not exist.\n\n";
}