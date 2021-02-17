#!/usr/bin/perl
use strict;
 use warnings;

my @qdub = qw(foo bar bat man lets);

my $string_dub = join(" ", @qdub);
print($string_dub, "\n");

 my @split_dub = split(" ", $string_dub);
 print(@split_dub);


