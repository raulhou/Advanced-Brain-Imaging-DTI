#!/bin/bash
# Skeletonisation: tbss_3_postreg and tbss_4_prestats (options as in the FSL TBSS practical)
# Usage: bash 09_tbss_skeleton.sh
set -e
cd $HOME/dti_practice/tbss

tbss_3_postreg -S
tbss_4_prestats 0.2
