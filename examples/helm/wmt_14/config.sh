#!/bin/bash

# wmt_14/config.sh - shared config for the WMT 14 per-step scripts.
# Sourced by each step*.sh after setup.sh.

WMT_PAIRS=(
    "wmt_14:language_pair=cs-en"
    "wmt_14:language_pair=de-en"
    "wmt_14:language_pair=fr-en"
    "wmt_14:language_pair=hi-en"
    "wmt_14:language_pair=ru-en"
)

EMBED_PROVIDERS=("jina" "google")
