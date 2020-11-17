#!/usr/bin/perl -w

print " Hello, are you working with DNA or Protein  samples: ";

my $input = <STDIN>;
chomp $input;

choice($input);

    sub choice{
	my ($molecule) = @_; 
	my ($input) = 5

if $input = 0 {
		exit;
	
	}elsif ($molecule eq "DNA") {
		print "Pulling up DNA Files...\n\n";
	}elsif ($molecule eq "Protein"){
		print "Pulling up Protein Files...\n\n";
	}else{
		--input
		print "No Files Available..\n";
		return $molecule;
	}
	}

