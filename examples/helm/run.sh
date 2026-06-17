#!/bin/bash

# run.sh - run every benchmark in sequence.
#
# Each benchmark lives in its own subdirectory with one script per pipeline
# step plus a run.sh orchestrator. A benchmark can be run standalone, e.g.:
#   bash math/run.sh
# and an individual step can be run standalone, e.g.:
#   bash math/step5_plot_dkps.sh
# Comment out a line below to skip a benchmark.

set -e

cd "$(dirname "$0")"

bash math/run.sh
bash wmt_14/run.sh
bash legalbench/run.sh
bash medqa/run.sh
