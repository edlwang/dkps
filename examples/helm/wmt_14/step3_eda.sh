#!/bin/bash

# wmt_14/step3_eda.sh - Step 3: exploratory data analysis

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for pair in "${WMT_PAIRS[@]}"; do
        python eda.py                 --dataset "$pair" --sample 0.2 --embed_provider "$embed_provider"
    done
done
