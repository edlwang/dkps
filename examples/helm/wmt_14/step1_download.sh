#!/bin/bash

# wmt_14/step1_download.sh - Step 1: download raw data

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

bash download-scripts/download-wmt_14.sh
