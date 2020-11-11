#!/usr/bin/perl -w

$word = 'MNIDDKL';

# if-elseif-else conditionals
if ($word eq 'QSTVSGE') {
	print "QSTVSGE\n";

} elseif($word eq 'MRQQDMISHDEL') {
	print "MRQQDMISHDEL\n";
}

} elseif($word eq 'MNIDDKL') {
	print "MNIDDKL - - THE MAGIC WORD!\n";
}
} else {
	print "Is \$word\" a peptide? This program is not sure.\n";
}

exit;
