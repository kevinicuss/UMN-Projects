# how to split a filename in python

filename = "{Plot_2235}{Experiment_78}{Genotype_LH82}{Treatment_Control}{Day_10}.tiff"
print(filename)

#geno_name = filename.split("}{")
#print(geno_name)
#print()
#geno_name = geno_name[1]
#print(geno_name)
#geno_name = geno_name.split("_")
#geno_name = geno_name[2]
#print(geno_name)

#Get day
day = filename.split("}{")
print(day)
day = day[3]
print(day)
day = day.split("_")
day= day[1]
print(day)
day = day.split("}")
day = day[0]
print(day)