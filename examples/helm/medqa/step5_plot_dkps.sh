#!/bin/bash

# medqa/step5_plot_dkps.sh - Step 5: plot DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

python plot_dkps.py           --dataset "$MEDQA_DATASET" --embed_model onehot
