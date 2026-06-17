#!/bin/bash

# math/step5_plot_dkps.sh - Step 5: plot DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        python plot_dkps.py           --dataset "$subject" --embed_provider "$embed_provider"
    done
done
