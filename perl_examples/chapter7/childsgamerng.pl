#!/usr/bin/perl

use strict;
use warnings;

#declare variables

my $count;
my $input;
my $number;
my $sentences;
my $story;

#parts of sentences in @array

my @nouns = (
	'dad', 'TV', 'Mom', 'Harpo'
	);

my @verbs = (
	'ran', 'walked', 'giggled', 'sang'
	);

my @prepositions = (
	'to the store', 'down the road', 'to prison where they reside to this day'
	);

#seed the rng.
srand(time|$$);

#reset the story to the empty string each time through loop

do {
	$story = '';

#Make 6 sentences per story
	for ($count = 0; $count < 6; $count++) {
		$sentences = $nouns[int(rand(scalar @nouns))]
				. " "
				.$verbs [int(rand(scalar @verbs))]
				." "
				.$nouns[int(rand(scalar @nouns))]
				. " "
				. $prepositions[int(rand(scalar @prepositions))]
				.'.';
			$story .= $sentences;
}

# print story.
print "\n",$story,"\n";


#getting /user input

print "\nType\"quit\" to quit, or press Enter to continue: ";

	$input = <STDIN>;

} until ($input =~ /^\s*q/i); 


