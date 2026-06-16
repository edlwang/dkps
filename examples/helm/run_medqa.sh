#!/bin/bash

# run_medqa.sh - MedQA benchmark

source "$(dirname "$0")/setup.sh"

# bash download-scripts/download-med_qa.sh

# python extract.py             --dataset med_qa

# python eda.py                 --dataset med_qa --embed_model onehot
# python run_dkps.py            --dataset med_qa --embed_model onehot --runner dkps --n_replicates 1024
python plot_dkps.py           --dataset med_qa --embed_model onehot

# python run_dkps.py            --dataset med_qa --embed_model onehot --runner qselect --n_replicates 1024
python plot_qselect.py        --dataset med_qa --embed_model onehot
