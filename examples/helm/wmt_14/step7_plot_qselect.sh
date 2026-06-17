#!/bin/bash

# wmt_14/step7_plot_qselect.sh - Step 7: plot qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for pair in "${WMT_PAIRS[@]}"; do
        python plot_qselect.py        --dataset "$pair" --score_col meteor --embed_provider "$embed_provider"
    done
done
