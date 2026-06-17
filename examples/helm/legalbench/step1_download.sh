#!/bin/bash

# legalbench/step1_download.sh - Step 1: download raw data

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

bash download-scripts/download-legalbench.sh
