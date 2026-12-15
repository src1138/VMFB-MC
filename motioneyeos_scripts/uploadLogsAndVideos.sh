#!/bin/bash

mount -o remount,rw /
rclone --config /root/.config/rclone/rclone.conf copy /data/output/Camera1 vmfb_gdrive:/VMFB_2026-2027_Trial/Testing/Videos --include "*.mp4"
rclone --config /root/.config/rclone/rclone.conf copy /data/output/Camera1 vmfb_gdrive:/VMFB_2026-2027_Trial/Testing/Videos --include "*.jpg"
rclone --config /root/.config/rclone/rclone.conf copy /data/log vmfb_gdrive:/VMFB_2026-2027_Trial/Testing/Logs
