#!/usr/bin/perl -w

#DNA sequence
$DNA = "AAAATTTTCCCCGGGG";
	print $DNA

#substr the bases
substr($DNA, 0, 3, "TTTT"); 
substr($DNA, 4, 7, "AAAA");
substr($DNA, 8, 11, "GGGG"); 
substr($DNA, 12, 15, "CCCC");
print $DNA, "\n";

#Reverse
$DNA = reverse $DNA;
print $DNA;
