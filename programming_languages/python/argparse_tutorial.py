#!/bin/python

#https://docs.python.org/3/howto/argparse.html#id1

### Argparse tutorial

#ls command is useful when run without any options at all. It defaults to displaying the contents of the current directory.

#import package

#pip install argparse

#argparse.ArgumentParser() = initializes the parser so that you can start to add custom arguments.
#parser.add_argument() = To add your arguments

#name, type, and required =  important parameters to note for this method
	#name =  exactly what it sounds like — the name of the command line field

	#type =  is the variable type that is expected as an input

	#required = parameter is a boolean for whether or not this command line field is mandatory or not

	#nargs = There is no need to create a new argument for each new value (you also can’t possibly know how many values a user will input!) 
	#		 you can specify the number (or arbitrary number) of inputs the argument should expect.

#add_mutually_exclusive_group() : It allows for us to specify options that conflict with each other. 

import argparse

parser = argparse.ArgumentParser()
parser.parse_args()

#Running the script without any options results in nothing displayed to stdout. Not so useful.
#The second one starts to display the usefulness of the argparse module. We have done almost nothing, but already we get a nice help message.
#The --help option, which can also be shortened to -h, is the only option we get for free (i.e. no need to specify it). 
#Specifying anything else results in an error. But even then, we do get a useful usage message, also for free.

#--------Introducing Positional Arguments

import argparse

parser = argparse.ArgumentParser()
parser.add_argument("echo")
args = parser.parse_args()

print(args.echo)

#We’ve added the add_argument() method, which is what we use to specify which command-line options the program is willing to accept. 
#In this case, I’ve named it echo so that it’s in line with its function.
#Calling our program now requires us to specify an option.
#The parse_args() method actually returns some data from the options specified, in this case, echo.
#The variable is some form of ‘magic’ that argparse performs for free (i.e. no need to specify which variable that value is stored in). You will also notice that its name matches the string argument given to the method, echo.

import argparse
parser = argparse.ArgumentParser()
parser.add_argument("square", help="display a square of a given number")
args = parser.parse_args()
print(args.square**2)

#That didn’t go so well. That’s because argparse treats the options we give it as strings, 
#unless we tell it otherwise. So, let’s tell argparse to treat that input as an integer:

import argparse
parser = argparse.ArgumentParser()
parser.add_argument("square", help="display a square of a given number",
                    type=int)
args = parser.parse_args()
print(args.square**2)

# cmd line input: python3 prog.py 4

#--------- Positional Arguments

#Sometimes, you don’t want to use the flag’s name in the argument. You can use a positional argument to eliminate the 
#need to specify the --name flag before inputting the actual value. Below are two versions — 
#the first without positional arguments (multiply.py), and the second using positional arguments 
#(multiply_with_positional.py).


#Without positional arguments
import argparse

parser = argparse.ArgumentParser()
parser.add_argument('--x', type=int, required=True)
parser.add_argument('--y', type=int, required=True)
args = parser.parse_args()
product = args.x * args.y

print('Product:', product)

#With Positional Arguments
import argparse

parser = argparse.ArgumentParser()
parser.add_argument('x', type=int)
parser.add_argument('y', type=int)
args = parser.parse_args()
product = args.x * args.y

print('Product:', product)


# Multiple argments nargs
import argparse
parser = argparse.ArgumentParser()
parser.add_argument('--values', type=int, nargs=3)
args = parser.parse_args()
sum = sum(args.values)
print('Sum:', sum)

# you can also specify nargs= '+' if you want an unspecified number of arguments.

#------------Conflicting options

#So far, we have been working with two methods of an argparse.ArgumentParser instance. 
#Let’s introduce a third one, add_mutually_exclusive_group(). It allows for us to specify options that conflict 
#with each other. Let’s also change the rest of the program so that the new functionality makes more sense: 
#we’ll introduce the --quiet option, which will be the opposite of the --verbose one:

import argparse

parser = argparse.ArgumentParser()
group = parser.add_mutually_exclusive_group()
group.add_argument("-v", "--verbose", action="store_true")
group.add_argument("-q", "--quiet", action="store_true")
parser.add_argument("x", type=int, help="the base")
parser.add_argument("y", type=int, help="the exponent")
args = parser.parse_args()
answer = args.x**args.y

if args.quiet:
    print(answer)
elif args.verbose:
    print("{} to the power {} equals {}".format(args.x, args.y, answer))
else:
    print("{}^{} == {}".format(args.x, args.y, answer))