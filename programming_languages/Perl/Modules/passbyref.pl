#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

my @i = ('1', '2', '3');
my @j = ('a', 'b', 'c');

# When calling multiple arrays you must use backslashs or all outputs will be in first array only.
reference_sub(\@i, \@j);

print "In main program before calling subroutine: i = " . "@i\n";
print "In main program before calling subroutine: j = " . "@j\n";

exit;

#be sure to label your variables as scalar.
sub reference_sub {
	my($i, $j) = @_;

	print "In subroutine : i = " . "@i\n";
	print "In subroutine : j = " . "@j\n";

	push(@i, '4');
	shift(@j);
}

