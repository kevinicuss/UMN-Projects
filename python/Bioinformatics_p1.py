#Bioinformatics Data Skills Book Part I  Notes

# Make assertions 

assert() # if the statement evaluated to false, the assert function will stop the program and raise an error


#Let code Test code - Unit testing 

EPS = 0.00001 # small number used to compare floating-point values

def add(x,y):
	return x + y

def test_add():
	"""Test the add() function works for a a variety of numeric types"""

	assert(add(2,3) == 5)
	assert(add(-2,3) ==1)
	assert(add(-1,-1) == -2)
	assert(abs(add(2.4,0.1)-2.5) < EPS)