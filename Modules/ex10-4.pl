#!/usr/bin/perl

#make a subroutine that passes hash by value

my %hash = (
	'1' => 'one',
	'2' => 'two',
	'3' => 'three',
	'4' => 'four'
	);

print by_value(%hash);
print by_reference(%hash);

sub by_value {
	my %hash = @_;

	return $hash{'1'};
}

sub by_reference { 
	my %hash = @_; 
	
	return $$hash{'1'};
}