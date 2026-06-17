#!/bin/bash

# medqa/step7_plot_qselect.sh - Step 7: plot qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

python plot_qselect.py        --dataset "$MEDQA_DATASET" --embed_model onehot
