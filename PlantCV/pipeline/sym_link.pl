#!/bin/perl
use strict;
use warnings;
use Getopt::Long();
# make a perl script that can iterate through a directory an feed it into a a file that can make a shell script for linking the 
#raw reads in Eva's 


my $usage = "\nUsage: $0 --in_dir <directory with input files> --output <output matrix file> --help <help on usage of script>\n\n";

my ($in_dir, $output, $help);

Getopt::Long::GetOptions(
'in_dir=s' => \$in_dir,
'output=s' => \$output,
'h|help' => \$help
);

if (defined($help)) {
      die $usage;
}
if (!defined($in_dir) || !defined($output) ) {
      die "\nAll file names must be provided\n$usage\n\n";
}
if (! (-d $in_dir) || -e $output) {
      die "\nThere is a problem with the parameters that were provided\n\n";
}

my $path = $in_dir;
my @files_to_read;

# Run subroutine to traverse directory path
# to obtain full path of only .gz files
traverse($path);

# Open output file
open (my $output_fh, '>', $output) or die ("Can't open $output\n\n");

# Run through array of file names and print plantCV command to run
foreach my $files (@files_to_read) {
      print "$files\n";

      # command to commit file to sym link
      print $output_fh "ln -sf /home/hirschc3/shared/puccinia_coronata_reads/$files /scratch.global/props027/pucc_sym_links/puccinia_coronata_reads\n";
}
      # subroutine to traverse through and return a filepath for all .gz files in a directory path
sub traverse {
      my ($thing) = @_;

      if ($thing =~ /\.gz/) {
            #print "$thing\n";
            push @files_to_read, $thing;
      }

      return if not -d $thing;
      opendir my $dh, $thing or die "\nNot sure but can't open $thing as directory\n\n";
      while (my $sub = readdir $dh) {
            next if $sub eq '.' or $sub eq '..';
            traverse("$thing/$sub");
      }
      close $dh;
      return;
}

exit;


      