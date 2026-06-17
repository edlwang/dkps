#!/bin/bash

# math/extra_embed_compare.sh - [SPECIAL] embedding comparison for
# math:subject=counting_and_probability. Not part of the numbered pipeline;
# run on its own when comparing embedding providers/models.

STEP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$STEP_DIR/.."
source setup.sh
source "$STEP_DIR/config.sh"

# EMBED_DATASET="math:subject=counting_and_probability"

# EMBEDDINGS=(
#     # "jina"
#     # "google"
#     # "litellm text-embedding-3-large"
#     # "openrouter sentence-transformers/all-minilm-l6-v2"
#     # "huggingface microsoft/codebert-base"
#     "sentence-transformers nomic-ai/nomic-embed-text-v2-moe"
# )

# for embed_cfg in "${EMBEDDINGS[@]}"; do
#     read -r provider model <<< "$embed_cfg"

#     if [ -z "$model" ]; then
#         outdir="results/embed-${provider}"
#         model_args=()
#     else
#         model_safe="${model//\//_}"
#         outdir="results/embed-${provider}-${model_safe}"
#         model_args=(--embed_model "$model")
#     fi

#     echo "=== Embedding: provider=$provider model=${model:-default} ==="
#     python run_dkps.py \
#         --runner dkps \
#         --dataset "$EMBED_DATASET" \
#         --embed_provider "$provider" \
#         "${model_args[@]}" \
#         --outdir "$outdir"
# done

# python plot_dkps_compare_embeddings.py --dataset "$EMBED_DATASET"
