#!/usr/bin/perl -w

print " Hello, are you working with DNA or Protein  samples: ";

my $answer = <STDIN>;
chomp $answer;

choice($answer);

    sub choice{
	my ($molecule) = @_; 
	my ($input) = 5;

for ($input > 0) {
	print "one moment\n\n";
	}elsif ($molecule eq "DNA") {
		print "Pulling up DNA Files...\n\n";
		}elsif ($molecule eq "Protein"){
			print "Pulling up Protein Files...\n\n";
			return $molecule;
		}else{
			--$input;
			print $input,"\n\n";
			print " Hello, are you working with DNA or Protein samples: ";
			$input = <STDIN>;
		
		}
	}
}
