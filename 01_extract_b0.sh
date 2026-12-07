#!/bin/bash
# Extract b0 volumes from the fieldmap (Synb0 b0_merged, volume 1) and from the DWI (volume 0)
# Usage: bash 01_extract_b0.sh sub-421568
set -e
SUBJ=$1
P=$HOME/dti_practice
OUT=$P/out/$SUBJ
mkdir -p $OUT

fslroi $P/data/$SUBJ/dwi/${SUBJ}_dwi $OUT/nodif 0 1
fslroi $P/given/${SUBJ}_b0_merged $OUT/nodif_synth 1 1
