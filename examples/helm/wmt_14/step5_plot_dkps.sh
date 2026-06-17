#!/bin/bash

# wmt_14/step5_plot_dkps.sh - Step 5: plot DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for pair in "${WMT_PAIRS[@]}"; do
        python plot_dkps.py           --dataset "$pair" --score_col meteor --embed_provider "$embed_provider"
    done
done
