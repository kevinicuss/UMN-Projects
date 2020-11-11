#!usr/bin/perl

# lokk at perls built in knowledge of numbers and strings
$num = 1234;
$str = '1234';

#print variables
print $num, " ", $str, "\n";

#add together
$num_or_str = $num + $str;
print $num_or_str, "\n";

#concatenate strings
$num_or_str = $num . $str;
print $num_or_str;
exit;
