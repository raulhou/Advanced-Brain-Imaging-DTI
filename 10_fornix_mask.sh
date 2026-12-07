#!/bin/bash
# Isolate the fornix from the JHU white matter atlas (label 6: fornix, column and body) with fslmaths,
# then restrict the 3D fornix mask to the 1 voxel TBSS skeleton
# Usage: bash 10_fornix_mask.sh
set -e
cd $HOME/dti_practice/tbss/stats

fslmaths $FSLDIR/data/atlases/JHU/JHU-ICBM-labels-1mm -thr 6 -uthr 6 -bin fornix_mask
fslmaths fornix_mask -mas mean_FA_skeleton_mask fornix_skeleton_mask
