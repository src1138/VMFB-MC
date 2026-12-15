#!/bin/bash

sleep 3
dtStamp=$(date +%F_%X)
VMFB_logfile="/data/log/VMFB_$(date +%F).log"
touch "$VMFB_logfile"
echo "$dtStamp	VID	SAVED	MP4">> "$VMFB_logfile"
DEP_flagfile="/data/etc/dep_flag.txt"
if [ $(cat "$DEP_flagfile") == "1" ]; then 
depfile=$(find /data/output/ -type f -exec ls -t {} + | grep -E '.mp4$' | head -n 1);
mv $depfile  "${depfile%%.*}"_DEP."${depfile##*.}";
echo "$dtStamp	VID	DEP	MP4">> "$VMFB_logfile"
else
echo "$dtStamp	VID	NODEP	MP4">> "$VMFB_logfile"
touch "$DEP_flagfile"
echo "0" > "$DEP_flagfile"
echo "$dtStamp	DEP_FLAG	RESET	MP4">> "$VMFB_logfile"; fi
