#!/usr/bin/perl
use strict;
use warnings;

#P(x; μ) = (e^-u) (μ^x) / x!: Here u is lamda and x is observed and e is Eulers number 2.71828

#Eulers number
my $e = 2.71828;

#lambda means average number observed and k is the number actually observed
my ($lambda, $k) = @ARGV;

#standard deviation
my $std = sqrt($lambda);
print("$std\n\n",);

#this formula gives the factorial of k for our formula
my $ln_factorial = 
	(0.5 * log(2 * 3.14159265358979))
	+ ($k + 0.5) * log($k)
	- $k + 1 / (12 * $k)
	- 1 / (360 * ($k ** 3));
	print 2.71828 ** $ln_factorial, "\n";


my $euler = ($e/($e**$lambda));
my $change = ($lambda ** $k);

print("euler: $euler,\n");
print("ln_factorial: $ln_factorial\n");
print("change: $change\n");
#input out variables to formula to see if there is significance to observed depth
my $poisson = ($euler * $change) / (2.71828 ** $ln_factorial);
				
#print out distribution

print("$poisson\n\n");



