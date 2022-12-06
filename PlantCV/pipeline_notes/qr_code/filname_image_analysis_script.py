## Making a script that can alter the name of the files for my experiment to the correct format
#Need to be able to parse through each experiment folder H8 - H13
#Need to be able to insert correct information based on plot such as ; genotype, seed year, plant date, lot #, etc..

# Maybe try dictionaries in python, but might try pearl if unsuccessful.

import os

def main():
	i = 0
	path="/Users/propst/Desktop/H11"
	for filename in os.listdir(path):