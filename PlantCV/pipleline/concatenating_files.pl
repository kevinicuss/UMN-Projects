use strict;
use Getopt::Long;



# this is a program to concatenate all the files found in our output file into one datafile

#bring in the output directory with Getopt.
# sample run: plantcv_cmd_prompt_from_dir.pl  --in_dir <directory_with_input_files>  --output <file_cmd_prompt> --help <help on usage of script>
my $usage = "\nUsage: $0 --in_dir <directory with input files> --output <file_cmd_prompt> --help <help on usage of script>\n\n";

my ($in_dir, $output, $help);

Getopt::Long::GetOptions('in_dir=s' => \$in_dir,
             'output=s' => \$output,
             'h|help' => \$help
            );

if (defined($help)) {
    die $usage;
}

# say if the input direcotry and out put are not defined end program
if (!defined($in_dir) || !defined($output) ) {
    die "\nAll file names must be provided\n$usage\n\n";
}
#this specifies the a -d and -e are required for pregram to continue
if (! (-d $in_dir) || -e $output) {
    die "\nThere is a problem with the parameters that were provided\n\n";
}    

# open the directory with you files and read them into your foreach loop
open(my $dir_fh < $in_dir) or die "can't open directory";

#open new file to feed data into 
open(my $file_fh >> $output) or die "can't open new file";

# split up the filenames into an array to be checked one at a time.
@files_to_read = split('', $dir_fh);

#goes thorugh directory files looking for txt.
# if the file is a txt file append into $file_fh
# Need to get rid of headers at the top of all but the first file still
foreach my $files ($dir_fh) {
	chomp($files);
	print "$files\n";
	if($files =~ /^(\./\.txt$/) {
		print($files ">>" $file_fh);
	}
}
close($file_fh);
close($dir_fh);
  

