#!/usr/bin/perl
use strict; 
use warnings;

#declare and initialize variables

my $size_of_set = 12;
my $maximum_length = 30;
my $minimum_length = 15;

#initialized array to store DNA
my @random_DNA = ( );

#seed the random generator
srand(time|$$);

#subroutine call 
@random_DNA = make_random_DNA_set( $minimum_length,$maximum_length, $size_of_set);

#print results
print "Here is an array of $size_of_set generated DNA sequnenses\n";
print " with lengths between $minimum_length and $maximum_length: \n\n";

foreach my $dna (@random_DNA) {
	print "$dna\n";
}
print "\n";
exit;

#set up subroutines

sub make_random_DNA_set { 
my ( $minimum_length, $maximum_length, $size_of_set) = @_;

#length of dna frag
my $length;

#dna frag
my $dna;

#set of dna frags
my @set; 

#create set of random dna
for (my $i = 0; $i < $size_of_set ; ++$i) { 
	$length = randomlength ( $minimum_length, $maximum_length);

	#make random dna fragment
	$dna = make_random_DNA($length);

	#add dna ffragment to to @set
	push( @set, $dna );
	}
return @set;
}


# will generate a random number between the minimum_length an maximum_length
sub randomlength { 
my ($min_length, $max_length) = @_;
return (int(rand($max_length - $min_length + 1))+$min_length );
}

# make DNA

sub make_random_DNA {
	my ($length) = @_;
	my $dna; 
	for (my $i=0; $i < $length ; ++$i) { 
		$dna .= randomnucleotide( );
	}
	return $dna ;
}

# Need to inlude randomnucleotide subroutine

sub randomnucleotide { 
my (@nucleotides) = ('A', 'C', 'G', 'T');

return randomelement (@nucleotides);
}

sub randomelement {
	my (@array) = @_;
	return $array[rand @array];
}
