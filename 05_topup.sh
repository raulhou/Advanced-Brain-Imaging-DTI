#!/bin/bash
# Run topup, then make the brain mask for eddy (as in the FSL practical)
# Usage: bash 05_topup.sh sub-421568
set -e
SUBJ=$1
OUT=$HOME/dti_practice/out/$SUBJ

topup --imain=$OUT/b0_pair --datain=$OUT/acqparams.txt --config=b02b0.cnf \
      --out=$OUT/topup_b0 --iout=$OUT/topup_b0_iout --fout=$OUT/topup_b0_fout

fslmaths $OUT/topup_b0_iout -Tmean $OUT/hifi_nodif
bet $OUT/hifi_nodif $OUT/hifi_nodif_brain -m -f 0.2
