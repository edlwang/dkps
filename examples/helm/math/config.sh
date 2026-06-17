#!/bin/bash

# math/config.sh - shared config for the MATH per-step scripts.
# Sourced by each step*.sh after setup.sh.

MATH_SUBJECTS=(
    "math:subject=algebra"
    "math:subject=counting_and_probability"
    "math:subject=geometry"
    "math:subject=intermediate_algebra"
    "math:subject=number_theory"
    "math:subject=prealgebra"
    "math:subject=precalculus"
)

EMBED_PROVIDERS=("jina" "google")
