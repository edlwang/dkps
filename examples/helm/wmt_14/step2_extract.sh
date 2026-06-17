#!/bin/bash

# wmt_14/step2_extract.sh - Step 2: extract to .tsv

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

python extract.py --dataset wmt_14
