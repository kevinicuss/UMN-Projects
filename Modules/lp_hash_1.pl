#!usr/bin/perl
use strict;
use warnings;

#set the input for the hash

print "Hello, Please enter name of relative: \n";
my $relative = <STDIN>;
chomp $relative;

if ($relative eq " "){
	exit;
};

#make the hash
my %family_hash = (
	'Fred', 'Flintsone',
	'Wilma', 'Rubble',
	'Dino' , '',
	'Barney', 'Rubble',
);



print $family_hash{$relative};

