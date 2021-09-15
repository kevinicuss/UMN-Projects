# Code I used to run trimmomatic on raw reads. I still need to run trimmomatic on reference sequences
# I ran this in my terminal on msi at /scratch.global/props027 

Files from Eva's files: sample_biglist_for_trimmomatic.txt, adapter_file_fixed.txt

TERMINAL COMMAND: #sbatch —-array 1-162 trimmomatic.sh

#!/bin/bash
#SBATCH -N 1
#SBATCH -n 1
#SBATCH --mem=20gb
#SBATCH --time=18:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=props027@umn.edu
#SBATCH -o /scratch.global/props027/e_o_files/trim.out
#SBATCH -e /scratch.global/props027/e_o_files/trim.err

module load trimmomatic/0.33


ISOLATE="$(/bin/sed -n ${SLURM_ARRAY_TASK_ID}p /scratch.global/props027/sample_biglist_for_trimmomatic.txt | cut -f 1)"

java -jar $TRIMMOMATIC/trimmomatic.jar PE -phred33 -threads 4 -trimlog
/scratch.global/propst027/trimmomatic/${ISOLATE}_trimlog.txt
/scratch.global/props027/pucc_sym_links/puccinia_coronata_reads/${ISOLATE}_R1_001.fastq.gz
/scratch.global/props027/pucc_sym_links/puccinia_coronata_reads/${ISOLATE}_R2_001.fastq.gz
/scratch.global/props027/trimmomatic/${ISOLATE}_forward_paried.fastq.gz
/scratch.global/props027/trimmomatic/${ISOLATE}_forward_unparied.fastq.gz
/scratch.global/props027/trimmomatic/${ISOLATE}_reverse_paried.fastq.gz
/scratch.global/props027/trimmomatic/${ISOLATE}_reverse_unparied.fastq.gz
LEADING:10 TRAILING:10 SLIDINGWINDOW:4:15 ILLUMINACLIP:/scratch.global/props027/adapter_file_fixed.txt:2:30:10:2:keepBothReads MINLEN:100


##IMPORTANT! make sure that lines 23-31 are 1 command they should be counted as only 1 line. So line 23-31 should just be line 23