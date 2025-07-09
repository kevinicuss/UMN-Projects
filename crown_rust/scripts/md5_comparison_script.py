#!/bin/python

#md5_file_comparison.py
#Kevin Propst
#August 30, 2021

#https://docs.python.org/3/library/argparse.html
#https://docs.python.org/3/howto/argparse.html#id1

# bash cmd: python3.8 md5_comparison_script.py -h '/Users/propst/Documents/crown_rust/md5_home.txt' -s '/Users/propst/Documents/crown_rust/md5_scratch.txt' -o 'python_out.py' 

# This is the python version of the md5 script that will make sure that the files at the home location and the scratch location 
# contain the same keys and .fastq.gz values

#import packages 
import argparse

parser = argparse.ArgumentParser()
#group = parser.add_mutually_exclusive_group()
parser.add_argument('--h', type = argparse.FileType('r'), required = True)
parser.add_argument('--s', type = argparse.FileType('r'), required = True)
parser.add_argument('--o', type = argparse.FileType('w'), required = True)

args = parser.parse_args()
#print(args.h.readlines())

home_in = args.h
home_reads = (home_in.readlines())
scratch_in = args.s
scratch_reads = (scratch_in.readlines())
print(str(scratch_reads)+'\n')

out_fh = args.o

# for lines in home_in:
# 	print(line.readlines())
