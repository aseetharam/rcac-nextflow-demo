#!/bin/bash
set -euo pipefail
# 02_prewarm_cache.sh - Pre-pull Singularity/Apptainer containers for nf-core/demo.
#
# Expected runtime: 5-15 minutes (depends on network and cache state).
# Required environment: Run on a Gautschi compute node (sinteractive session).
#                       nextflow/25.10.04 module must be loaded.
#
# Safe to rerun. Existing images in the cache are skipped.
#
# Note: The local hello pipeline does not need containers (it only runs echo).
# This script prewarns the cache for nf-core/demo only.
#
# Usage:
#   module purge && module load nextflow/25.10.04
#   export GAUTSCHI_ACCOUNT=<your-account>
#   bash scripts/02_prewarm_cache.sh

# ---------------------------------------------------------------------------
# Setup
# ---------------------------------------------------------------------------
WORKSHOP_DIR="${RCAC_SCRATCH}/nextflow-workshop"
export NXF_SINGULARITY_CACHEDIR="${WORKSHOP_DIR}/singularity-cache"
export NXF_HOME="${WORKSHOP_DIR}/.nextflow"
export NXF_WORK="${WORKSHOP_DIR}/work-prewarm"
export NXF_OPTS="-Xms1g -Xmx4g"

mkdir -p "${NXF_SINGULARITY_CACHEDIR}" "${NXF_HOME}" "${NXF_WORK}"

echo "=== Prewarming container cache ==="
echo "Cache directory: ${NXF_SINGULARITY_CACHEDIR}"
echo ""

# ---------------------------------------------------------------------------
# Strategy: run nf-core/demo in test mode. Nextflow will pull the containers
# into NXF_SINGULARITY_CACHEDIR as part of normal execution. Subsequent runs
# reuse the cached images.
# ---------------------------------------------------------------------------

ACCOUNT="${GAUTSCHI_ACCOUNT:-}"
if [[ -z "${ACCOUNT}" ]]; then
    echo "ERROR: Set GAUTSCHI_ACCOUNT so child SLURM jobs can specify an account." >&2
    exit 1
fi

echo "--- Prewarming nf-core/demo containers ---"
nextflow run nf-core/demo \
    -profile test,purdue_gautschi \
    --cluster_account "${ACCOUNT}" \
    -r 1.1.0 \
    --outdir "${WORKSHOP_DIR}/prewarm-demo" \
    2>&1 | tail -5
echo ""

# ---------------------------------------------------------------------------
# Cleanup prewarm work directories (keep the cache)
# ---------------------------------------------------------------------------
echo "Cleaning up prewarm work directories..."
rm -rf "${WORKSHOP_DIR}/work-prewarm"
rm -rf "${WORKSHOP_DIR}/prewarm-demo"

echo ""
echo "=== Cache prewarmed ==="
echo "Images in cache:"
ls -1 "${NXF_SINGULARITY_CACHEDIR}"
