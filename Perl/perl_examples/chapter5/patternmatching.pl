#!/usr/bin/perl
$proteinfilename = 'NM_021964fragment.pep';

open(PROTEINFILE, $proteinfilename);

$protein = <PROTEINFILE>;

print $protein, "\n\n";

$motif = "ADSV";

if ($protein =~ /$motif/) {
	print "Found it";
}

else{
	print "Nope\n\n";
} 
$motif1 = "KNDE";

if ($protein =~ /$motif1/) {
	print "2nd times a charm";
}

else{
	print "Nope";
}
