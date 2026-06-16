#!/bin/bash

# run_legalbench.sh - LegalBench benchmark

source "$(dirname "$0")/setup.sh"

# bash download-scripts/download-legalbench.sh

# python extract.py --dataset legalbench

LEGALBENCH_SUBSETS=(
    "legalbench:subset=abercrombie"
    "legalbench:subset=international_citizenship_questions"
    "legalbench:subset=corporate_lobbying"
    "legalbench:subset=function_of_decision_section"
    "legalbench:subset=proa"
)

for subset in "${LEGALBENCH_SUBSETS[@]}"; do
    # python eda.py                 --dataset "$subset" --embed_model onehot
    # python run_dkps.py            --dataset "$subset" --embed_model onehot --runner dkps --n_replicates 1024
    python plot_dkps.py           --dataset "$subset" --embed_model onehot

    # python run_dkps.py            --dataset "$subset" --embed_model onehot --runner qselect --n_replicates 1024
    python plot_qselect.py        --dataset "$subset" --embed_model onehot
done
