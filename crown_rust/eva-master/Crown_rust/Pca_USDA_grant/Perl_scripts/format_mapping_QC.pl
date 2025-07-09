#! /usr/bin/perl -w

# add_annotation_to_fasta.pl

# This script will take two different fasta files and add annotations from an annotation file to the header line

# Eva Henningsen
# February 24th, 2020

#Settings and options
use strict;
use Getopt::Long();

#Usage line that would be printed in terminal
my $usage = "\nUsage: $0 --in1 <fasta file> --out1 <fasta file output> --help <help on usage of script>\n\n";

# Declaring input variables
my ($in1, $out1, $help);

# Setting up options
Getopt::Long::GetOptions('in1=s' => \$in1,
                         'out1=s' => \$out1,
                         "h|help" => \$help
                         );

# If help is defined, quit and print usage statement
if (defined($help)) {
    die $usage;
}
#If in1, in2, or in3 are not defined, quit and print usage statement
if (!defined($in1)) {
    die $usage;
}

open (my $in1_fh, '<', $in1);

open (my $out1_fh, '>', $out1);

print $out1_fh "Isolate\tType\tValue\n";

while (my $line = <$in1_fh>) {

	chomp $line;

	if ($line =~ /TOTAL/) {

		my ($name1, $stuff1) = split(/ /, $line, 2);

		print $out1_fh $name1, "\t", "total_reads", "\t";

	} elsif ($line =~ /quality/) {

		my ($name2, $stuff2) = split(/ /, $line, 2);

		print $out1_fh $name2, "\t", "60_MAPQ", "\t";

	} elsif ($line =~ /unmapped/) {

		my ($name3, $stuff3) = split(/ /, $line, 2);

		print $out1_fh $name3, "\t", "No_multi_or_unmap", "\t";

	} elsif ($line =~ /good/) {

		my ($name4, $stuff4) = split(/ /, $line, 2);

		print $out1_fh $name4, "\t", "30_MAPQ", "\t";

	} else {

		print $out1_fh $line, "\n";
	}
}

close $in1_fh;
close $out1_fh;

exit;