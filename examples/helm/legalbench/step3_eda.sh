#!/bin/bash

# legalbench/step3_eda.sh - Step 3: exploratory data analysis

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for subset in "${LEGALBENCH_SUBSETS[@]}"; do
    python eda.py                 --dataset "$subset" --embed_model onehot
done
