#!/bin/bash -l
#SBATCH -N 1
#SBATCH -n 16
#SBATCH --time=24:00:00      
#SBATCH -o /scratch.global/botki009/e_o_files/bwa.o
#SBATCH -e /scratch.global/botki009/e_o_files/bwa.e
#SBATCH --mail-type=ALL
#SBATCH --mail-user=botki009@umn.edu
#SBATCH --job-name=bwa.sh
#SBATCH --mem=20G 
#SBATCH --array=1-6
module load bwa
#location of LIST file

cd /home/hirschc3/botki009/

LINE=$(sed -n "$SLURM_ARRAY_TASK_ID"p ~/trim_samples.txt)

bwa mem -t 16 /scratch.global/botki009/pilon/pilon2/pilon2_a3.fasta ~/trimmomatic/${LINE}_forward_paried.fastq.gz ~/trimmomatic/${LINE}_reverse_paried.fastq.gz > /home/hirschc3/botki009/6_iso_alignment/${LINE}_paired.sam



#!/bin/bash -l        
#PBS -l walltime=0:30:00,nodes=1:ppn=1,mem=2gb 
#PBS -m ae
#PBS -M henni164@umn.edu
#PBS -N fastqc 

#qsub -t 1-326 -v LIST=sample_biglist.txt fastqc.pbs
#203 = 261 and 262 
#qsub -t 261-262 -v LIST=sample_biglist.txt fastqc.pbs

module load fastqc/0.11.8
cd /scratch.global/henni164/pca_illumina_analysis/
  
ISOLATE="$(/bin/sed -n ${PBS_ARRAYID}p ${LIST} | cut -f 1)"

fastqc -o /scratch.global/henni164/pca_illumina_analysis/fastqc --noextract -f fastq /home/figueroa/data_release/umgc/novaseq/190826_A00223_0196_AHK2FHDMXX/Figueroa_Project_006/${ISOLATE}.fastq.gz

# Updated Task array

#!/bin/bash -l
#SBATCH



