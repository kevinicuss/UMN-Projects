#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

# Declare the variables
my $count;
my $input;
my $number;
my $sentence;
my $story;

# Here are the arrays of parts of sentences:
my @nouns = (
'Dad',
'TV',
'Mom',
'Groucho',
'Rebecca',
'Harpo',
'Robin Hood',
'Joe and Moe',
);

my @verbs = (
'ran to',
'giggled with',
'put hot sauce into the orange juice of',
'exploded',
'dissolved',
'sang stupid songs with',
'jumped with',
);

my @prepositions = (
'at the store',
'over the rainbow',
'just for the fun of it',
'at the beach',
'before dinner',
'in New York City',
'in a dream',
'around the world',
);

# Seed the random number generator.
srand(time|100);

# This do-until loop composes six-sentence "stories".
#  until the user types "quit".
do {
    # (Re)set $story to the empty string each time through the loop
    $story = '';

# Make 6 sentences per story.
    for ($count = 0; $count < 6; $count++) {

$sentence  = $nouns[int(rand(scalar @nouns))]
            . " " 
            . $verbs[int(rand(scalar @verbs))]
            . " "
            . $nouns[int(rand(scalar @nouns))]
            . " "
            . $prepositions[int(rand(scalar @prepositions))] 
            . '. ';
           $story .= $sentence;
}
           # Print the story.
    print "\n",$story,"\n";

    print "\nType \"quit\"to quit, or press Enter to continue: ";

    $input = <STDIN>;

    # Exit loop at user's request
}  until($input =~ /^\s*q/i);

exit;
















