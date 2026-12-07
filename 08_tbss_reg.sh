#!/bin/bash
# Collect every subject's FA, then tbss_1_preproc and tbss_2_reg (all subjects together)
# Usage: bash 08_tbss_reg.sh
set -e
P=$HOME/dti_practice
mkdir -p $P/tbss

for d in $P/out/sub-*; do
  cp $d/dti_FA.nii.gz $P/tbss/$(basename $d)_FA.nii.gz
done

cd $P/tbss
tbss_1_preproc *.nii.gz
tbss_2_reg -T
