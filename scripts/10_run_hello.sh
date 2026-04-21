#!/bin/bash
set -euo pipefail
# 10_run_hello.sh - Run the local hello pipeline on Gautschi.
#
# Expected runtime: < 5 seconds.
# Required environment: Gautschi compute node, nextflow/25.10.04 loaded.
#
# This runs the minimal hello/main.nf pipeline with the local executor.
# No containers, no SLURM child jobs. It exists to verify that Nextflow
# is installed and working before moving to a real nf-core pipeline.
#
# Usage:
#   module purge && module load nextflow/25.10.04
#   bash scripts/10_run_hello.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "=== Running local hello pipeline ==="
echo "  Pipeline: ${REPO_DIR}/hello/main.nf"
echo ""

nextflow run "${REPO_DIR}/hello"

echo ""
echo "--- Try with a custom greeting ---"
nextflow run "${REPO_DIR}/hello" --greeting "Howdy"

echo ""
echo "=== Hello pipeline complete ==="
