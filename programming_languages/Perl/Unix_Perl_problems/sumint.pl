#!/usr/bin/perl
#sumint.pl
use strict;
use warnings;

die "usage: sumint.pl <limit>\n" unless @ARGV ==1;
my ($limit) = @ARGV;
my $sum = 1;

for (my $i = $limit; $i > 0 ; $i--) {$sum *= $i}
print("$sum\n");