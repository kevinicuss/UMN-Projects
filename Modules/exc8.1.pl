#!/usr/bin/perl
# Translate a DNA sequence in all six reading frames

sub dnaID {

	
	my $count = 0;
	my $errors = 0;

	my $dna = @_;
	my $length = length($dna);
	print ("$dna\n\n";

		if ($dna eq 'A'){
			++$count;
		}
		if ($dna eq 'C'){
			++$count;
		}
		if ($dna eq 'G'){
			++$count;
		}
		if ($dna eq 'T'){
			++$count;
		}
		else{
			print "Not DNA"
			exit;


	}


}
