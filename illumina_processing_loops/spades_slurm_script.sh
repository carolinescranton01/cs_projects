#!/bin/bash
#SBATCH --job-name=spades_meta
#SBATCH --output=spades_%A_%a.out
#SBATCH --error=spades_%A_%a.err
#SBATCH --time=48:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=5G
#SBATCH --array=1-$(wc -l < /[REPLACE WITH YOUR FILE PATH, ie. /xdisk/kcooper/carolinescranton/testdata/clean_reads]/samples.txt)

# Load environment if needed
source ~/.bashrc
conda activate [CHANGE TO YOUR ENVIRONMENT NAME]

# Get sample name for this array task
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" /[REPLACE WITH YOUR FILE PATH, ie. /xdisk/kcooper/carolinescranton/testdata/clean_reads]/samples.txt)

# Define paths
FASTQ_DIR=[REPLACE WITH YOUR FILE PATH, ie. /xdisk/kcooper/carolinescranton/testdata/clean_reads]
OUTDIR=${FASTQ_DIR}/${SAMPLE}_spades

# Run SPAdes
~/.conda/envs/Assemblers/bin/spades.py \
  --meta \
  -1 ${FASTQ_DIR}/${SAMPLE}_R1_clean.fastq \
  -2 ${FASTQ_DIR}/${SAMPLE}_R2_clean.fastq \
  -o ${OUTDIR} \
  -t 8