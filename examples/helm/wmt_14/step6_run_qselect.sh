#!/bin/bash

# wmt_14/step6_run_qselect.sh - Step 6: run qselect

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for pair in "${WMT_PAIRS[@]}"; do
        OMP_NUM_THREADS=1 python run_dkps.py            --dataset "$pair" --score_col meteor --sample 0.2 --runner qselect --n_replicates 1024 --embed_provider "$embed_provider"
    done
done
