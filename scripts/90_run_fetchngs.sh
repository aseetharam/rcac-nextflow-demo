#!/bin/bash
set -euo pipefail
# 90_run_fetchngs.sh - (BONUS) Run nf-core/fetchngs on Gautschi.
#
# Expected runtime: 5-15 minutes depending on SRA server speed.
# Required environment: Gautschi compute node, nextflow/25.10.04 loaded.
#
# NOTE: fetchngs depends on external SRA/ENA availability. If the SRA servers
# are slow or unreachable, this pipeline may time out or fail. This is expected
# and not a configuration error.
#
# Usage:
#   export GAUTSCHI_ACCOUNT=<your-account>
#   bash scripts/90_run_fetchngs.sh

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
echo "=== Running nf-core/fetchngs (bonus) ==="
echo "  Profile:  purdue_gautschi"
echo "  Account:  ${ACCOUNT}"
echo "  Input:    ${REPO_DIR}/samplesheets/fetchngs_ids.csv"
echo ""

cd "${WORKSHOP_DIR}"

nextflow run nf-core/fetchngs \
    -profile purdue_gautschi \
    --cluster_account "${ACCOUNT}" \
    -r 1.12.0 \
    -c "${REPO_DIR}/configs/workshop.config" \
    -params-file "${REPO_DIR}/params/fetchngs.yaml" \
    --input "${REPO_DIR}/samplesheets/fetchngs_ids.csv" \
    --outdir "${WORKSHOP_DIR}/results-fetchngs"

echo ""
echo "=== nf-core/fetchngs complete ==="
echo "Results: ${WORKSHOP_DIR}/results-fetchngs"
