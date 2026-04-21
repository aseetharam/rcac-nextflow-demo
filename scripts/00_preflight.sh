#!/bin/bash
set -euo pipefail
# 00_preflight.sh - Verify that the Gautschi environment is ready for the workshop.
#
# Expected runtime: < 10 seconds
# Required environment: Run on a Gautschi login or compute node.
#
# Checks:
#   1. Hostname contains "gautschi"
#   2. nextflow/25.10.04 module is available
#   3. $RCAC_SCRATCH is set and writable
#   4. apptainer is available
#   5. java resolves

PASS=0
FAIL=0

check() {
    local label="$1"
    shift
    if "$@" > /dev/null 2>&1; then
        echo "[PASS] ${label}"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] ${label}"
        FAIL=$((FAIL + 1))
    fi
}

echo "=== Nextflow Workshop Pre-flight Checks ==="
echo ""

# 1. Hostname
if hostname | grep -qi gautschi; then
    echo "[PASS] Hostname contains 'gautschi'"
    PASS=$((PASS + 1))
else
    echo "[FAIL] Hostname does not contain 'gautschi'. Are you on Gautschi?"
    FAIL=$((FAIL + 1))
fi

# 2. Nextflow module
if module avail nextflow/25.10.04 2>&1 | grep -q "nextflow/25.10.04"; then
    echo "[PASS] nextflow/25.10.04 module is available"
    PASS=$((PASS + 1))
else
    echo "[FAIL] nextflow/25.10.04 module not found. Contact rcac-help@purdue.edu."
    FAIL=$((FAIL + 1))
fi

# 3. RCAC_SCRATCH
if [[ -n "${RCAC_SCRATCH:-}" ]] && [[ -w "${RCAC_SCRATCH}" ]]; then
    echo "[PASS] \$RCAC_SCRATCH is set and writable (${RCAC_SCRATCH})"
    PASS=$((PASS + 1))
else
    echo "[FAIL] \$RCAC_SCRATCH is not set or not writable."
    FAIL=$((FAIL + 1))
fi

# 4. Apptainer
if command -v apptainer > /dev/null 2>&1; then
    echo "[PASS] apptainer $(apptainer --version 2>&1)"
    PASS=$((PASS + 1))
elif command -v singularity > /dev/null 2>&1; then
    echo "[PASS] singularity $(singularity --version 2>&1) (symlink to apptainer)"
    PASS=$((PASS + 1))
else
    echo "[FAIL] Neither apptainer nor singularity found on PATH."
    FAIL=$((FAIL + 1))
fi

# 5. Java
if command -v java > /dev/null 2>&1; then
    echo "[PASS] java is available"
    PASS=$((PASS + 1))
else
    echo "[FAIL] java not found. It should be pulled in by the nextflow module."
    FAIL=$((FAIL + 1))
fi

echo ""
echo "=== Results: ${PASS} passed, ${FAIL} failed ==="

if [[ "${FAIL}" -gt 0 ]]; then
    echo "Fix the failures above before proceeding."
    exit 1
else
    echo "All checks passed. You are ready for the workshop."
    exit 0
fi
