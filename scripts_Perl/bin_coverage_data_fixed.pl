#! /user/bin/perl -w

use strict;
use Getopt::Long();

my $usage = "\nUsage: $0 --in_file <Input file> --contig_lengths <contig lengths file> --w <Window size> --out <Output file> --help <help on usage of script>\n\n";

my ($in_file, $contig_lengths, $window_size, $out, $help);

Getopt::Long::GetOptions('in_file=s' => \$in_file,
						 'contig_lengths=s' => \$contig_lengths,
						 'w=i' => \$window_size,
						 'out=s' => \$out,
						 'h|help' => \$help
						 );

open(my $in_file_fh, '<', $in_file) || die "Cannot open input file $in_file\n\n";

my $windownum;
my %bin_count_hash;

while (my $line = <$in_file_fh>) {
	chomp $line; 
	my ($chr, $pos, $coverage) = split ("\t", $line);
	if ($chr !~ /PGCI/) {
		next;
	}
	$chr =~ s/PGCI010*//;
	$chr =~ s/\.\d//;
	$windownum=($pos/$window_size);
	if (int($windownum) != $windownum) {
		$windownum = int($windownum);
	}
	else {
		$windownum = $windownum - 1;
	}
	$bin_count_hash{$chr}{$windownum}+=$coverage;
}


close $in_file_fh;


open (my $contig_lengths_fh, '<', $contig_lengths) || die "Cannot open file $contig_lengths\n\n";
chomp(my @lengths = <$contig_lengths_fh>);
close $contig_lengths_fh;

open (my $out_fh, '>', $out) || die "Cannot open file $out\n\n";

print $out_fh "Contig\tStart\tStop\tCoverage\n";

for (my $i=1; $i<604; ++$i) {
	my $chr = $i;

	my $windows = $lengths[$i] / $window_size;

	foreach (my $j = 0; $j<$windows,; ++$j) {
		my $start = $j*$window_size+1;
		my $stop = $start +$window_size - 1;
		my $count = 0;

		if (defined $bin_count_hash{$i}{$j}) {
			$count += $bin_count_hash{$i}{$j};

		}
		my $average_count = $count / $window_size;
		print $out_fh "$i\t$start\t$stop\t$average_count\n";
	}
}

close $out_fh;

exit;