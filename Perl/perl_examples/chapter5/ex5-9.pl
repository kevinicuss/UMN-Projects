#usr/bin/perl

#switching 2 bases in a DNA string

$DNA = "ATCCGGTA";
substr($DNA,0, 1, 'T');
substr($DNA, -2, 1, 'A');
print $DNA;