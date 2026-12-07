#!/bin/bash
# Create acqparams.txt: phase encoding direction (3 values) + total readout time from the json header
# Row 1 = DWI b0, row 2 = synthetic b0 (readout time 0, as in Synb0)
# acqparams_eddy.txt = row 1 only, because eddy refuses a readout time of 0
# Usage: bash 03_acqparams.sh sub-421568
set -e
SUBJ=$1
P=$HOME/dti_practice
OUT=$P/out/$SUBJ
JSON=$P/data/$SUBJ/dwi/${SUBJ}_dwi.json

read PED TRT < <(python3 -c "import json, sys; h = json.load(open(sys.argv[1])); print(h['PhaseEncodingDirection'], h['TotalReadoutTime'])" $JSON)

case $PED in
  i)  V="1 0 0" ;;
  i-) V="-1 0 0" ;;
  j)  V="0 1 0" ;;
  j-) V="0 -1 0" ;;
  k)  V="0 0 1" ;;
  k-) V="0 0 -1" ;;
esac

echo "$V $TRT" >  $OUT/acqparams.txt
echo "$V 0"    >> $OUT/acqparams.txt
echo "$V $TRT" >  $OUT/acqparams_eddy.txt
