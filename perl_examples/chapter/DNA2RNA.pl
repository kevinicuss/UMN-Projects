#!/usr/bin/perl -w
my $DNA = "AAACTCGCAATATGATGCGTACGTACTG";

my $RNA = $DNA;

$RNA =~ tr/T/U/;

print $RNA;