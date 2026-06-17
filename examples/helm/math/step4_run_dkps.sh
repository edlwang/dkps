#!/bin/bash

# math/step4_run_dkps.sh - Step 4: run DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        python run_dkps.py            --dataset "$subject" --runner dkps --n_replicates 1024 --embed_provider "$embed_provider"
    done
done
