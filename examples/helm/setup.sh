#!/bin/bash

# setup.sh - common environment for the per-benchmark run scripts.
# Source this from each run_<benchmark>.sh (and from run.sh).

set -e
source ~/.secrets

export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=1
