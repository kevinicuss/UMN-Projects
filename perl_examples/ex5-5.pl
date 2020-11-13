#!/bin/perl -w

# Percentage of hydrophobic amino acids in protein.
#bring in and open protein file
print "Please enter the name of your file: ";

$protein_name = <STDIN>;
chomp $protein_name;

#opens file into an array
unless (open (PROFILE, $protein_name)) { 
	print "Cannot open file\"$protein_name\"\n\n";
	}

@AA = <PROFILE>;

close PROFILE;

#Make each element an individual scalar
$AA = join ( '', @AA);

#Remove potential white space
$AA =~ s/\s//g;

# Explode into an array so we can look at each indiv element
@AA = split('', $AA);

 $protein_len = length($AA);
 print $protein_len, "\n";

#initial counts of hydrophibic and hydrophillc AA
 $hpaa = 0;
 $hyphill = 0;

#Loop for counting hpaa 
foreach $AA (@AA){
if ($AA eq 'A'){
	++$hpaa;
}elsif($AA eq "G"){
	++$hpaa;
}elsif($AA eq "V"){
	++$hpaa;
}elsif($AA eq "L"){
	++$hpaa;
}elsif($AA eq "I"){
	++$hpaa;
}elsif($AA eq "P"){
	++$hpaa;
}elsif($AA eq "F"){
	++$hpaa;
}elsif($AA eq "M"){
	++$hpaa;
}elsif($AA eq "W"){
	++$hpaa;
}else{
	++$hyphill;
}
}


#totals
print $hpaa, "\n";
print $hyphill, "\n\n";

#perent hydrophobic
print $hpaa/$protein_len, "\n";

#output file
$tmpfile = "countacid";

unless (open(COUNTACID, ">tmpfile")) {
	print "Cannot open file \"tmpfile\"\n\n";
}
print COOUNTACID $hypaa, "\n";
}
close (COUNTACID);
unlink "tmpfile";
#@hydrophobic = "A", "G", "V", "L", "I", "P", "F", "M", "W";

