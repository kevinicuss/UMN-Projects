#!/usr/bin/perl -w
# Reverse transcribe RNA - DNA

$RNA = "ACGGGAGGACGGGAAAAUUACUACGGCAUUAGC";

$DNA = $RNA;

$DNA =~ s/U/T/g;

print "$DNA\n";

exit;
