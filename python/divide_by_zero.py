#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Tue Jun 22 10:04:28 2021

@author: propst
"""

def spam(divide_by):
    try:
        return 42 / divide_by
    except ZeroDivisionError:
        print("Error: Invalid Argument")
        
print(spam(2))
print(spam(12))
print(spam(0))
print(spam(1))