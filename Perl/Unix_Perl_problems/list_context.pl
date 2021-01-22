#!/usr/bin/perl
use strict;
use warnings;

my($x, $y, $z) = (1, 2, 3);
print("x = $x  y = $y  z = $z\n\n");

($x, $y) = ($x, $y);
print("x = $x  y = $y\n");

