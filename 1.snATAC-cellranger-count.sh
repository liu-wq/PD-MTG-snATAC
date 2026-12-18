

#! /bin/bash
#$ -cwd
#$ -l h_vmem=8G
#$ -e Err/cellranger-$TASK_ID.err
#$ -o Err/cellranger-$TASK_ID.out
#$ -l h_rt=72:00:00
#$ -pe smp 8
#$ -binding linear:8
#$ -R y
#$ -l os=RedHat7

#$ -t 1-4

# cellranger-atac-2.1.0
SEEDFILE=fastq.txt # List of FASTQ directories, one sample per line
samp=$(awk "NR==$SGE_TASK_ID" $SEEDFILE | awk '{print $1}')
reads=$(awk "NR==$SGE_TASK_ID" $SEEDFILE | awk '{print $1}')

ref="refdata-cellranger-arc-GRCh38-2020-A-2.0.0"

mkdir $SGE_TASK_ID
cd $SGE_TASK_ID
samp=s$SGE_TASK_ID

cellranger-atac count --id $samp --reference=$ref --fastqs $reads
