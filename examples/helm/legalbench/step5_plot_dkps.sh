#!/bin/bash

# legalbench/step5_plot_dkps.sh - Step 5: plot DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for subset in "${LEGALBENCH_SUBSETS[@]}"; do
    python plot_dkps.py           --dataset "$subset" --embed_model onehot
done
