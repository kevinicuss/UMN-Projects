#!/usr/bin/perl

# This code gives examples of how to match, substitute, count, read in a file

# string matching
=~ m//
if ($s =~ m/GAATTC/)

#String Matching
=~ //
if ($s =~ /GAATTC/)

# Not Match
!~ //
 if ($s !~ m/GAATTC/)

 #Sustitution
 =~ s///
  $s =~ s/thing/other/;

  #transliteration
  =~ tr///
  $count = $s =~ tr/A/A/;

   # Read in the REBASE file
    my $rebase_filehandle = open_file($rebasefile);

    while(<$rebase_filehandle>) {

        # Discard header lines
        ( 1 .. /Rich Roberts/ ) and next;

        # Discard blank lines
        /^\s*$/ and next;