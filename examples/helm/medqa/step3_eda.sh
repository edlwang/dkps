#!/bin/bash

# medqa/step3_eda.sh - Step 3: exploratory data analysis

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

python eda.py                 --dataset "$MEDQA_DATASET" --embed_model onehot
