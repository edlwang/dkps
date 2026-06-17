#!/bin/bash

# legalbench/step7_plot_qselect.sh - Step 7: plot qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for subset in "${LEGALBENCH_SUBSETS[@]}"; do
    python plot_qselect.py        --dataset "$subset" --embed_model onehot
done
