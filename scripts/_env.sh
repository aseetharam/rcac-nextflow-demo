#!/bin/bash
# _env.sh - Shared environment variables for all workshop scripts.
# Sourced by 10_run_hello.sh, 20_run_demo.sh, and 90_run_fetchngs.sh.
# Do not execute directly.
#
# Expected runtime: N/A (sourced, not executed)
# Required environment: $RCAC_SCRATCH must be set, nextflow module loaded

set -euo pipefail

# ---------------------------------------------------------------------------
# Account
# ---------------------------------------------------------------------------
# Set GAUTSCHI_ACCOUNT in your shell or pass --account <acct> to the wrapper.
# Scripts that source this file will fall back to this variable.
ACCOUNT="${GAUTSCHI_ACCOUNT:-}"
if [[ -z "${ACCOUNT}" ]]; then
    echo "ERROR: Set GAUTSCHI_ACCOUNT or pass --account <acct>." >&2
    exit 1
fi

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------
WORKSHOP_DIR="${RCAC_SCRATCH}/nextflow-workshop"
mkdir -p "${WORKSHOP_DIR}"

export NXF_HOME="${WORKSHOP_DIR}/.nextflow"
export NXF_WORK="${WORKSHOP_DIR}/work"
export NXF_SINGULARITY_CACHEDIR="${WORKSHOP_DIR}/singularity-cache"
export NXF_OPTS="-Xms1g -Xmx4g"

mkdir -p "${NXF_HOME}" "${NXF_WORK}" "${NXF_SINGULARITY_CACHEDIR}"

# ---------------------------------------------------------------------------
# Repo root (for configs and params)
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
