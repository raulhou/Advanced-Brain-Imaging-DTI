#!/bin/bash
# Run eddy (options as in the FSL practical)
# Usage: bash 06_eddy.sh sub-421568
set -e
SUBJ=$1
P=$HOME/dti_practice
OUT=$P/out/$SUBJ
D=$P/data/$SUBJ/dwi/${SUBJ}_dwi

eddy --imain=$D --mask=$OUT/hifi_nodif_brain_mask --index=$OUT/index.txt \
     --acqp=$OUT/acqparams_eddy.txt --bvecs=$D.bvec --bvals=$D.bval \
     --fwhm=0 --topup=$OUT/topup_b0 --flm=quadratic \
     --out=$OUT/eddy_unwarped_images --data_is_shelled --nthr=3
