#!/usr/bin/perl
use warnings;
use strict;
use warnings;

use strict;
use Getopt::Long();
# use to like --variant variants.vcf to open and read data
# Use --out outputfile right after 
my $usage = "\nUsage: $0 --variant <var file> --out <var output file> --help <help on usage of script>\n\n";

my ($variant, $out, $help);

Getopt::Long::GetOptions('variant=s' => \$variant,
						 'out=s' => \$out,
                         'h|help' => \$help
                         );

if (defined($help)) {
    die $usage;
}

# Open gff in file to modify and output to print to 
open (my $var_in_fh, '<', $variant) or die ("Can't open $variant\n\n");
open (my $out_fh, '>', $out) or die ("Can't open $out\n\n");

#initialize counts
	my $A =  0;
	my $B =  0;
	my $C =  0;
	my $AB = 0;
	my $AC = 0;
	my $BC = 0;
	my $ABC = 0;


#while loop to remove the lines that are before out dataset
while ( my $line = <$var_in_fh>){
	chomp $line;
	if ($line =~ /^#.*$/){
		next;
		}
# need to find a way to distinguish between the 0/0, 0/1, and 1/1 from the rest of the 

# trying to split up the chrom info into scalar elements based on their groups 
	my @chrom = split ("\t", $line);
	#print "@chrom\n\n";

	my $pathA = $chrom[9];
	#print "$pathA\n";
	my $pathB = $chrom[10];
	my $pathC = $chrom[12];

	my $Agene = '';
	my $Bgene = '';
	my $Cgene = '';

#isolate the pathogen strains using regex
	if ($pathA =~ /^([0-9\/.]+):/){
		 $Agene = $1;
		#print "$Agene\n\n";
	}
	if ($pathB =~ /^([0-9\/.]+):/){
		 $Bgene = $1;
		#print "$Bgene\n\n";
	}
	if ($pathC =~ /^([0-9\/.]+):/){
		 $Cgene = $1;
		#print "$Cgene\n\n";
	}
#print "A gene: $Agene\n";
#print "B gene: $Bgene\n";
#print "C gene: $Cgene\n";
#print "$Agene\n\n";




# rough if statments for how to collect comparison data

		if ($Agene eq $Bgene && $Agene eq $Cgene){
		 $ABC = $ABC + 1;
			}elsif ($Agene eq $Bgene && $Agene ne $Cgene){
			 $AB = $AB + 1, $C = $C + 1;
			}elsif ($Agene ne $Bgene && $Agene eq $Cgene){
			 $AC = $AB + 1, $B = $B + 1;
			}elsif ($Bgene eq $Cgene && $Bgene ne $Agene){
			 $BC = $BC + 1, $A = $A + 1;
			}elsif ($Agene eq '' | $Bgene eq '' | $Cgene eq ''){
			next;
	}	
}	

#	print out the comparisons into the ouput file	
	print $out_fh "Unique A's: $A\n";
	print $out_fh "Unique B's: $B\n";
	print $out_fh "Unique C's: $C\n";
	print $out_fh "A and B pairs: $AB\n";
	print $out_fh "A and C pairs: $AC\n";
	print $out_fh "B and C pairs: $BC\n";
	print $out_fh "ABC matches: $ABC\n";

close $var_in_fh;
close $out_fh;
	exit;