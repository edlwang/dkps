#!/bin/bash

# setup.sh - common environment for the per-benchmark run scripts.
# Source this from each run_<benchmark>.sh (and from run.sh).

set -e
source ~/.secrets

export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=1

# Base directory for the on-disk embedding cache (dkps.embed). Defaults to
# ./.cache (relative to cwd, i.e. examples/helm) when unset. Uncomment to
# relocate the whole cache tree, e.g. to a shared or larger disk.
export DKPS_CACHE_DIR=/home/local/KHQ/edward.wang/code/dkps/examples/helm/.cache/

