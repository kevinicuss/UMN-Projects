## Extract adapters for demultiplexing
## input format: i7+i5 in each column
## Eva Henningsen 11/25/19

#!usr/bin/perl -w

use strict;
use Getopt::Long();

my $usage = "\nUsagre: $0 --in <input file> --out <output file> -- help <help on usage of script\n\n";

my ($in, $out, $help);

Getopt::Long::GetOptions('in=s' => \$in,
						 'out=s' => \$out,
						 'h|help' => \$help);

if (defined($help)) {
	die $usage;
}
if (!defined($in)) {
	die $usage;
}
if (-e $out) {
	die "\nOutput file $out already exists!\n\n";
}


my $i7part1 = "CAAGCAGAAGACGGCATACGAGAT";
my $i7part2 = "GTCTCGTGGGCTCGG";
my $i5part1 = "AATGATACGGCGACCACCGAGATCTACAC";
my $i5part2 = "TCGTCGGCAGCGTC";


open (my $in_fh, '<', $in) || die "\nCan't open $in\n\n";
open (my $out_fh, '>', $out) || die "\nCan't open $out\n\n";

while (my $line = <$in_fh>) {
	chomp $line;

	my($i7, $i5) = split(/\+/, $line);

	my $i7_complete = $i7part1.$i7.$i7part2;
	my $i7_complete_rev = reverse $i7_complete;
	$i7_complete_rev =~ tr/ACGTacgt/TGCAtgca/;

	my $i5_complete = $i5part1.$i5.$i5part2;
	my $i5_complete_rev = reverse $i5_complete;
	$i5_complete_rev =~ tr/ACGTacgt/TGCAtgca/;

	print $out_fh ">$i7\n$i7_complete\n>R_$i7\n$i7_complete_rev\n>$i5\n$i5_complete\n>R_$i5\n$i5_complete_rev\n";
}

close $in_fh;
close $out_fh;
exit;