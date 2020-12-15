#! /usr/bin/perl -w

# ready_gff_for_proteinortho.pl

# This script will take a GFF file and output a modified GFF file that is appropriate for use with proteinortho

# Cory Hirsch & Eva Henningsen
# April 1, 2019

use strict;
use Getopt::Long();

my $usage = "\nUsage: $0 --gff_in <gff file> --out <gff output file> --help <help on usage of script>\n\n";

my ($gff_in, $out, $help);

Getopt::Long::GetOptions('gff_in=s' => \$gff_in,
						 'out=s' => \$out,
                         'h|help' => \$help
                         );

if (defined($help)) {
    die $usage;
}

# Open gff in file to modify and output to print to 
open (my $gff_in_fh, '<', $gff_in) or die ("Can't open $gff_in\n\n");
open (my $out_fh, '>', $out) or die ("Can't open $out\n\n");

# Loop through gff file
# Only retain lines that are CDS
# Modify attributes column to only have geneid (matches fasta file id's)

while (my $line = <$gff_in_fh>) {
	chomp $line;
	my @gff3 = split ("\t", $line);
	#my (undef, undef, $type, undef, undef, undef, undef, undef, $info) = split ("\t", $line);
	my $type = $gff3[2];
	my $info = $gff3[8];

	if ($type eq 'CDS') {
		$info =~ /^(ID=\w+\-T\d)/;
		my $short_id = $1;
		print "$short_id\n";
		pop @gff3;
		push @gff3, $short_id;

		my $new_line = join ("\t", @gff3);
		print $out_fh "$new_line;\n";
	}
}

close $gff_in_fh;
close $out_fh;

exit;