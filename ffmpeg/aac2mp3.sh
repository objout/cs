#!/bin/bash

if [ -z "$1" ] ; then
  echo "Usage: $0 <path to aac file>"
  exit 1
fi

FFMPEG_CMD="ffmpeg"
INPUT_FILE="$1"
OUTPUT_FILE="$(basename "$INPUT_FILE" .aac).mp3"

$FFMPEG_CMD \
  -i "$INPUT_FILE" \
  -c:a libmp3lame \
  -q:a 2 \
  "$OUTPUT_FILE"
