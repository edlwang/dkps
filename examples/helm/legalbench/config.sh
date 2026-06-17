#!/bin/bash

# legalbench/config.sh - shared config for the LegalBench per-step scripts.
# Sourced by each step*.sh after setup.sh.

LEGALBENCH_SUBSETS=(
    "legalbench:subset=abercrombie"
    "legalbench:subset=international_citizenship_questions"
    "legalbench:subset=corporate_lobbying"
    "legalbench:subset=function_of_decision_section"
    "legalbench:subset=proa"
)
