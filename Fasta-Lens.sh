#!/bin/bash

# Path to the FASTA file
fasta_file="/home/khaled/Course/TEST/LIS_G.fasta"

# Check if the file exists
if [ ! -f "$fasta_file" ]; then
  echo "FASTA file not found!"
  exit 1
fi

# Count number of sequences (number of lines starting with '>')
echo "Number of sequences:"
grep -c "^>" "$fasta_file"

# Print only headers
echo -e "\nHeaders in the file:"
grep "^>" "$fasta_file"

# Calculate and print sequence lengths
echo -e "\nSequence lengths:"
awk '/^>/ {if (seqlen) print seqlen; print; seqlen=0; next} {seqlen += length($0)} END {if (seqlen) print seqlen}' "$fasta_file"

# Print the full file content (optional)
# cat "$fasta_file"