#!/bin/bash

# medqa/step6_run_qselect.sh - Step 6: run qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

python run_dkps.py            --dataset "$MEDQA_DATASET" --embed_model onehot --runner qselect --n_replicates 1024
