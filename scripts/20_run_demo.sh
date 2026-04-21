#!/bin/bash
set -euo pipefail
# 20_run_demo.sh - Run nf-core/demo on Gautschi.
#
# Expected runtime: 5-8 minutes (with warm cache).
# Required environment: Gautschi compute node, nextflow/25.10.04 loaded.
#
# Usage:
#   export GAUTSCHI_ACCOUNT=<your-account>
#   bash scripts/20_run_demo.sh

# ---------------------------------------------------------------------------
# Parse optional --account flag
# ---------------------------------------------------------------------------
while [[ $# -gt 0 ]]; do
    case "$1" in
        --account)
            export GAUTSCHI_ACCOUNT="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1" >&2
            exit 1
            ;;
    esac
done

# ---------------------------------------------------------------------------
# Source shared environment
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/_env.sh"

# ---------------------------------------------------------------------------
# Run
# ---------------------------------------------------------------------------
echo "=== Running nf-core/demo ==="
echo "  Profile:  test,purdue_gautschi"
echo "  Account:  ${ACCOUNT}"
echo "  Work dir: ${NXF_WORK}"
echo ""

cd "${WORKSHOP_DIR}"

nextflow run nf-core/demo \
    -profile test,purdue_gautschi \
    --cluster_account "${ACCOUNT}" \
    -r 1.1.0 \
    -c "${REPO_DIR}/configs/workshop.config" \
    -params-file "${REPO_DIR}/params/demo.yaml" \
    --outdir "${WORKSHOP_DIR}/results-demo"

echo ""
echo "=== nf-core/demo complete ==="
echo "Results: ${WORKSHOP_DIR}/results-demo"
