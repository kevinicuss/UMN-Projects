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

type(Sequence)

#code to initiate new sequence object is the same

seq3 = Sequence('CAM_03', 'GTGTAAG')

seq3.id, seq3.seq

#####################################################

#Representing the Arguments with a NamedTuple

#new.py

#!/usr/bin/python3.8
"""Tetranucleotide frequency"""

import argparse
from typing import NamedTuple

class Args(NamedTuple)

"""Cmdline arguments"""
dna:str

#---------------------------------

def get_args()-> Args:
	"""get cmdline arguments"""

	parser = argparse.ArgumentParser(
		description = 'Tetranucleotide frequency',
		formatter_class = argparse.ArgumentDefaultsHelpFormatter)
	parser.add_argument('dna', metvar = 'DNA', help = 'Input DNA sequence')
	args = parser.parse_args()
	return Args(args.dna)

#---------------------------------

def main() -> None:
	"""Make Jazz Noises here"""

	args = get_args()
	print(args.dna/2)

#---------------------------------

if __name__=='__main__':
	main()

	