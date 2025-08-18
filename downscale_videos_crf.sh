#!/bin/bash
# Batch downscale all .mp4 files in this folder to 720p using CRF (quality-based)

for file in *.mp4; do
  # skip already downscaled files
  if [[ "$file" == *_720p.mp4 ]]; then
    continue
  fi

  echo "Processing $file ..."
  ffmpeg -i "$file" -vf "scale=-1:720" -c:v libx264 -crf 23 -preset fast -c:a aac -b:a 128k "${file%.mp4}_720p.mp4"
done
