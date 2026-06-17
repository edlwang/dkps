#!/bin/bash

# math/step3_eda.sh - Step 3: exploratory data analysis

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

for embed_provider in "${EMBED_PROVIDERS[@]}"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        python eda.py                 --dataset "$subject" --embed_provider "$embed_provider"
    done
done
