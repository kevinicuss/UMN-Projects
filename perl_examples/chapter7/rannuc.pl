#picking  a random nucleotide

#first design
sub randomnucleotide { 
my (@nucs) = @_;

return $nucs[rand @nucs];}

#second design  allows you to choose random nucleotide without have to declare your array each time
sub randomnucleotide { 
my(@nucs) = ('A', 'C', 'G', 'T');
return $nucs[rand @nucs];
}

#third design: Can select nucleotide from any array

sub randomnucleotide { 
my (@nucleotides)} = ('A', 'C', 'G', 'T');

return randomelement (@nucleotides);
}

sub randomelement {
	my (@array) = @_;
	return $array[rand @array];
}