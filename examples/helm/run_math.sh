#!/bin/bash

# run_math.sh - MATH benchmark

source "$(dirname "$0")/setup.sh"

# bash download-scripts/download-math.sh

# extract to .tsv
# python extract.py --dataset math

MATH_SUBJECTS=(
    "math:subject=algebra"
    "math:subject=counting_and_probability"
    "math:subject=geometry"
    "math:subject=intermediate_algebra"
    "math:subject=number_theory"
    "math:subject=prealgebra"
    "math:subject=precalculus"
)

for embed_provider in "jina google"; do
    for subject in "${MATH_SUBJECTS[@]}"; do
        # python eda.py                 --dataset "$subject"
        # python run_dkps.py            --dataset "$subject" --runner dkps --n_replicates 1024 --embed_provider "$embed_provider"
        python plot_dkps.py           --dataset "$subject"

        # python run_dkps.py            --dataset "$subject" --runner qselect --n_replicates 1024 --embed_provider "$embed_provider"
        python plot_qselect.py        --dataset "$subject"
    done
done

# # <<
# # [SPECIAL] Embedding comparison for math:subject=counting_and_probability

# # EMBED_DATASET="math:subject=counting_and_probability"

# # EMBEDDINGS=(
# #     # "jina"
# #     # "google"
# #     # "litellm text-embedding-3-large"
# #     # "openrouter sentence-transformers/all-minilm-l6-v2"
# #     # "huggingface microsoft/codebert-base"
# #     "sentence-transformers nomic-ai/nomic-embed-text-v2-moe"
# # )

# # for embed_cfg in "${EMBEDDINGS[@]}"; do
# #     read -r provider model <<< "$embed_cfg"

# #     if [ -z "$model" ]; then
# #         outdir="results/embed-${provider}"
# #         model_args=()
# #     else
# #         model_safe="${model//\//_}"
# #         outdir="results/embed-${provider}-${model_safe}"
# #         model_args=(--embed_model "$model")
# #     fi

# #     echo "=== Embedding: provider=$provider model=${model:-default} ==="
# #     python run_dkps.py \
# #         --runner dkps \
# #         --dataset "$EMBED_DATASET" \
# #         --embed_provider "$provider" \
# #         "${model_args[@]}" \
# #         --outdir "$outdir"
# # done

# # python plot_dkps_compare_embeddings.py --dataset "$EMBED_DATASET"
# # >>
