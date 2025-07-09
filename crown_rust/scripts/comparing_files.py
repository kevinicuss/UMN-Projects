#!/bin/python

# cmd: python3.8 comparing_files.py

#import regex package
import re


# Read in files and create new file to send in match objects

trim_set = open('/Users/propst/Documents/crown_rust/eva-master/Crown_rust/Pca_USDA_grant/sample_biglist_for_trimmomatic.txt', 'r')
new_trim_set = open('new_trim.txt', 'w')
repeats = open('shared_contents.txt', 'w')
read_set = open('/Users/propst/Desktop/r1_reads_02.txt', 'r')
new_read_set = open('new_read.txt', 'w')


# this will match up until  a '-' symbol and a digit is found 
for t in trim_set:
	t = t.strip()
	t = re.split(r'\_', t)
	new_trim_set.write("%s\n" %(t[0]))

		
#this will match up until  a '-' symbol and a digit is found 
for r in read_set:
	r = r.strip()
	r = re.split(r'\_',r)
	#print(r[0])
	new_read_set.write("%s\n" %(r[0]))



# close files
new_read_set.close()
new_trim_set.close()
trim_set.close()
read_set.close()

######## Compare the files #######

#reopen new files to compare
new_trim_set = open('new_trim.txt', 'r')
new_read_set = open('new_read.txt', 'r')

# reads similarities into new file and prints any differences
for line1 in new_trim_set:
 	for line2 in new_read_set:
 		same = set(new_trim_set).intersection(new_read_set)
 		diff = set(new_trim_set).difference(new_read_set)
 		print(diff)
 		#print(len(same))

for line in same:
    repeats.write(line)	

# for line1 in new_trim_set:
# 	for line2 in new_read_set:
# 		if line2 == line1:
# 			repeats.write(line1 +'\n')

#close all files
repeats.close()
new_read_set.close()
new_trim_set.close()
