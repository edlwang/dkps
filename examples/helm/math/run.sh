#!/bin/bash

# math/run.sh - MATH benchmark: run every pipeline step in sequence.
#
# Each step lives in its own script and can be run standalone, e.g.:
#   bash step5_plot_dkps.sh
# Comment out a line below to skip a step.

set -e

cd "$(dirname "$0")"

bash step1_download.sh
bash step2_extract.sh
bash step3_eda.sh
bash step4_run_dkps.sh
bash step5_plot_dkps.sh
bash step6_run_qselect.sh
bash step7_plot_qselect.sh

# bash extra_embed_compare.sh   # [SPECIAL] off by default
