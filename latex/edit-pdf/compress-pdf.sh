#!/bin/bash

if [ -z "$1" ] ; then
  echo "Usage: $0 <path to pdf file>"
  exit 1
fi

GS_CMD="gs"
INPUT_NAME=$(basename $1)
OUTPUT_ID=$(cat /proc/sys/kernel/random/uuid | cut -d '-' -f 1)
OUTPUT_NAME=$OUTPUT_ID-$INPUT_NAME
PDF_COMPAT_LEVEL=1.7

$GS_CMD \
  -sDEVICE=pdfwrite \
  -dCompatibilityLevel=$PDF_COMPAT_LEVEL \
  -dNOPAUSE \
  -dQUIET \
  -dBATCH \
  -dPrinted=false \
  -sOutputFile=$OUTPUT_NAME \
  $INPUT_NAME
