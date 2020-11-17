#!/usr/bin/perl
use strict; 
use warnings;

#declare variables
my $percent;
my @percentages;
my @results;

# An array initialized to empty list o store DNA in
my @random_DNA = ( );

#seed the rng

srand(time|$$);

#generate the data set of 10 dna sequences.
@random_DNA = make_random_DNA_set(10, 10, 10);

#Iterate through all pairs of sequences
for (my $k = 0; $k < scalar @random_DNA - 1; ++$k) {
	for (my $i = ($k + 1); $i < scalar @random_DNA; ++$i)
	{ $percent = matching_percentage($random_DNA [$k],$random_DNA[$i]);
		push (@percentages, $percent);
	}
}

# The average result: 
my $result = 0;

foreach $percent (@percentages) {
	$result += $percent;
}

$result = $result / scalar (@percentages);

#turn result inot percentage
$result = int ($result * 100);

print " In this run the experiment, the average percentage of \n";
print "matching positions is $result%\n\n";

exit;



#%%%%%%%%%%%%%% SUBROUTINES %%%%%%%%%%%%%%%%%%

#matching_percentage
# used to calculate the percentage of identical bases in two DNA sequences

sub matching_percentage { 
	my($string1, $string2) = @_;

	my($length) = length($string1);
	my ($position);
	my($count) = 0;

	for ($position=0; $position < $length ; ++$position) {
		if (substr($string1,$position,1) eq substr ($string2, $position,1)) {
			++$count;
		}
		return $count / $length;
	}

#make_random_DNA_set 
#subroutine to make random DNA: Accept parameters setting the max and min length -
#of  each string of DNA, and the number of DNA strings to make

sub make_random_DNA_set { 
		my ($minimum_length, $maximimum_length, $size_of_set) = @_;
	
	#length of each fragment
		my $length;

	# DNA fragment
		my $dna;

	# set of DNA fragments
		my @set;

		#create set of random DNA 
		for (my $i=0; $i < $size_of_set; ++$i) {
			#find random length between max and min
			$length = randomlength($minimum_length, $maximimum_length);

			#make random DNA fragment
			$dna = make_random_DNA($length);

			#add $dna frag to @set 
			push (@set, $dna);
		}
		return @set;
}

#randomlength
#Subroutine to pick random length between the max and min lengths inclusive

sub randomlength { 

my ($minlength, $maxlength) = @_;

# calculate and return a random number, add 1 one to make endpoints inclusive
# subtract and then add back minlength to get random num in correct interval
return (int(rand($maxlength - $minlength + 1)) + $minlength);
}

#make_random_DNA
#make a string of DNA of specified length

sub make_random_DNA { 
my($length) = @_;

my $dna;

for (my $i=0 ; $i < $length ; ++$i) {
 
	$dna .= randomnucleotide( );
	}
return $dna;
}

#randomnucleotide
sub randomnucleotide{
	my(@nucleotides) = ('A', 'C', 'G', 'T');
	return randomelement(@nucleotides);
}

#randomelement

sub randomelement{
	my @array = @_;
	return $array[rand @array];
}
}