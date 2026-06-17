#!/bin/bash

# math/step6_run_qselect.sh - Step 6: run qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        python run_dkps.py            --dataset "$subject" --runner qselect --n_replicates 1024 --embed_provider "$embed_provider"
    done
done
