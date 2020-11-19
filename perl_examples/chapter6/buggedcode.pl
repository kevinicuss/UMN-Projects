#!/usr/bin/perl 
#program with a couple bugs

#declare variables

my $dna = 'CGACGTCTTCTAAGGCGA';
my @dna;
my @recievingcommitment;
my $previousbase = '';
my $subsequence = '';
if (@ARGV) {
	my$subsequence = $ARGV[0];
	} else{
		$subsequence = 'TA';
	}
my $base1 = substr($subsequence, 0, 1);
my $base2 = substr($subsequence, 1, 1);

#explode DNA
@dna = split('', $dna);

foreach (@dna) { 
	if ($recievingcommitment) {
		print;
		next;
	  }elsif ($previousbase eq $base1) {
	  	if (/$base2/) {
	  		print $base1, $base2;
	  		$recievingcommitment = 1;
	  	}
	  }	
	  $previousbase = $_;
}
print "\n";