#!/bin/bash

# math/step7_plot_qselect.sh - Step 7: plot qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        python plot_qselect.py        --dataset "$subject" --embed_provider "$embed_provider"
    done
done
