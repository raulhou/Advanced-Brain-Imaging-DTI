#!/bin/bash
# Create index.txt for eddy: one "1" per DWI volume
# Usage: bash 04_index.sh sub-421568
set -e
SUBJ=$1
P=$HOME/dti_practice
OUT=$P/out/$SUBJ

N=$(fslnvols $P/data/$SUBJ/dwi/${SUBJ}_dwi)
printf '1 %.0s' $(seq $N) > $OUT/index.txt
