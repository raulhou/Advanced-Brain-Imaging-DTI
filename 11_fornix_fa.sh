#!/bin/bash
# Extract the average fornix FA of each subject into a text file with fslmeants
# (one line per subject, in the order of all_FA_skeletonised: alphabetical by subject)
# Usage: bash 11_fornix_fa.sh
set -e
cd $HOME/dti_practice/tbss/stats

fslmeants -i all_FA_skeletonised -m fornix_skeleton_mask -o fornix_FA_values.txt
