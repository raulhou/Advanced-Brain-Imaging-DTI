#!/bin/bash
# As in the FSL practical: keep the b=0 volumes and one shell with select_dwi_vols
# (the tensor is not a good model for multi shell data), then fit the tensor with dtifit.
# The practical's data has a b=1500 shell; this data has b=1000 and b=2000, so b=1000 is used.
# Usage: bash 07_dtifit.sh sub-421568
set -e
SUBJ=$1
P=$HOME/dti_practice
OUT=$P/out/$SUBJ

select_dwi_vols $OUT/eddy_unwarped_images.nii.gz $P/data/$SUBJ/dwi/${SUBJ}_dwi.bval $OUT/dti_data 0 -b 1000 \
                -obv $OUT/eddy_unwarped_images.eddy_rotated_bvecs

dtifit --data=$OUT/dti_data --mask=$OUT/hifi_nodif_brain_mask \
       --bvecs=$OUT/dti_data.bvec --bvals=$OUT/dti_data.bval --out=$OUT/dti
