#!/bin/bash

# run_wmt_14.sh - WMT 14 benchmark

source "$(dirname "$0")/setup.sh"

# bash download-scripts/download-wmt_14.sh

# python extract.py --dataset wmt_14

WMT_PAIRS=(
    "wmt_14:language_pair=cs-en"
    "wmt_14:language_pair=de-en"
    "wmt_14:language_pair=fr-en"
    "wmt_14:language_pair=hi-en"
    "wmt_14:language_pair=ru-en"
)

for embed_provider in "jina" "google"; do
    for pair in "${WMT_PAIRS[@]}"; do
        # python eda.py                 --dataset "$pair" --sample 0.2
        # OMP_NUM_THREADS=1 python run_dkps.py            --dataset "$pair" --score_col meteor --sample 0.2 --runner dkps --n_replicates 1024 --embed_provider "$embed_provider"
        python plot_dkps.py           --dataset "$pair" --score_col meteor

        # OMP_NUM_THREADS=1 python run_dkps.py            --dataset "$pair" --score_col meteor --sample 0.2 --runner qselect --n_replicates 1024 --embed_provider "$embed_provider"
        python plot_qselect.py        --dataset "$pair" --score_col meteor
    done
done
