#!/bin/bash
# Combine the two b0 images for topup
# Usage: bash 02_merge_b0.sh sub-421568
set -e
SUBJ=$1
OUT=$HOME/dti_practice/out/$SUBJ

fslmerge -t $OUT/b0_pair $OUT/nodif $OUT/nodif_synth
