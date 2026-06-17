#!/bin/bash

# legalbench/step4_run_dkps.sh - Step 4: run DKPS

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for subset in "${LEGALBENCH_SUBSETS[@]}"; do
    python run_dkps.py            --dataset "$subset" --embed_model onehot --runner dkps --n_replicates 1024
done
