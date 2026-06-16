#!/bin/bash

# run.sh - run every benchmark in sequence.
#
# Each benchmark lives in its own script and can be run standalone, e.g.:
#   bash run_math.sh
# Comment out a line below to skip a benchmark.

set -e

cd "$(dirname "$0")"

bash run_math.sh
bash run_wmt_14.sh
bash run_legalbench.sh
bash run_medqa.sh
