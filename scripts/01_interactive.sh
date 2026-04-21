#!/bin/bash
set -euo pipefail
# 01_interactive.sh - Launch an interactive SLURM session on a Gautschi CPU node.
#
# Expected runtime: Queues immediately on cpu partition during workshop hours.
# Required environment: Run from a Gautschi login node.
#
# Usage:
#   export GAUTSCHI_ACCOUNT=myaccount
#   bash scripts/01_interactive.sh
#
#   OR
#
#   bash scripts/01_interactive.sh --account myaccount

# ---------------------------------------------------------------------------
# Parse account from flag or environment
# ---------------------------------------------------------------------------
ACCOUNT="${GAUTSCHI_ACCOUNT:-}"

while [[ $# -gt 0 ]]; do
    case "$1" in
        --account)
            ACCOUNT="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1" >&2
            echo "Usage: $0 [--account <slurm-account>]" >&2
            exit 1
            ;;
    esac
done

if [[ -z "${ACCOUNT}" ]]; then
    echo "ERROR: Provide a SLURM account." >&2
    echo "  export GAUTSCHI_ACCOUNT=<your-account>" >&2
    echo "  OR" >&2
    echo "  $0 --account <your-account>" >&2
    exit 1
fi

echo "Requesting interactive session on cpu partition:"
echo "  Account:  ${ACCOUNT}"
echo "  Cores:    2"
echo "  Memory:   8 GB"
echo "  Time:     2 hours"
echo ""

sinteractive -A "${ACCOUNT}" -p cpu -n 2 --mem=8G -t 2:00:00
