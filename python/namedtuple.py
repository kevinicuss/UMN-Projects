# Python Bioinformatics Introducing named tuples

#1.) make empty list

seqs = list()

#2 verify seqs is a list.

type(seqs)

#3 how to add one value 
seq.append ('ACT')

#4 add multiple values
seqs.extend(['GCA', 'TTT'])

#5 How to make tuples
seqs = 'TCA', 'GCA', 'TTT'
type(seqs)
# anytime you put commas between items in a series. Usually parenthesis are placed around them 
seqs = ('TCA', 'GCA', 'TTT')
type(seqs)

#6 Tuples cannot be chaneged once they have been created sos the append fuction and seq[0]\
# will not work

#namedtuple() allows you to assign names to the fields. it can be imported from the collections module

from collections import namedtuple 

Sequence = namedtuple('Sequence', ['id','seq'])
type(Sequence)
# this creates a new 'Type'and makes Sequence into a function which you can use to generate new objects.

#7 use the new Sequnce() function

seq1 = Sequence('CAM_01', 'GTTGAGTGA')
type(seq1)

# you can use the field names and pass them as key/value pairs
seq2 = Sequence(seq = 'GTTTAACCC', 'CAM_02')
seq2

'ID = ' + seq1[0]
#prints ID = CAM_01

'seq =' + seq1[1].seq
#prints seq = GTTGAGTGA

###################################################

#ADDING TYPES to NAMED TUPLES

#you can add types to tuples using the NamedTuple class from the typing module

from typing import NamedTuple
class Sequence(NamedTuple):
	id: str
	seq: str