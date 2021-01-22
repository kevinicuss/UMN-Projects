#!/usr/bin/perl
use strict;
use warnings;

use strict;
use warnings;

my @animals = ('cat', 'dog', 'pig');

push @animals, "fox";
my $length = @animals;

print "the array now contains $length elements\n\n";

my @sorted_animals = sort(@animals);
print "@sorted_animals\n";

my @values = qw(1,2,34,5,6,7,8,9\n);
print("@values\n\n");

my @values2 = pop(@values);
print ("@values2\n\n");

pop(@values);
print("@values\n\n");
