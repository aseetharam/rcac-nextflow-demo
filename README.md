# rcac-nextflow-demo

![Nextflow](https://img.shields.io/badge/Nextflow-25.10.04-brightgreen)
![nf-core](https://img.shields.io/badge/nf--core-compatible-blue)
![License](https://img.shields.io/badge/License-MIT-yellow)

Workshop materials for **Genomics Exchange Session 7: Reproducible Bioinformatics
Using Nextflow** (April 21, 2026), delivered by Arun Seetharam at the Rosen Center
for Advanced Computing, Purdue University.

This repository contains launch scripts, parameter files, and a workshop-specific
Nextflow config overlay for running nf-core pipelines on the **Gautschi** cluster
using the `purdue_gautschi` institutional profile.

## Quick start

```bash
# On a Gautschi login node
git clone https://github.com/rcac-bioinformatics/rcac-nextflow-demo.git
cd rcac-nextflow-demo
bash scripts/00_preflight.sh
bash scripts/01_interactive.sh --account <your-account>

# Inside the interactive session
module purge
module load nextflow/25.10.04
bash scripts/10_run_hello.sh
bash scripts/20_run_demo.sh
```

See [docs/quickstart.md](docs/quickstart.md) for the full walkthrough.

## Repository layout

| Path | Purpose |
|:-----|:--------|
| `hello/main.nf` | Minimal local pipeline demonstrating channels, processes, and `debug true` |
| `scripts/` | Shell wrappers for preflight, interactive session, cache warming, and pipeline runs |
| `configs/workshop.config` | Nextflow overlay that caps resources and enables reports |
| `params/` | Per-pipeline YAML parameter files |
| `samplesheets/` | Input CSV for the bonus fetchngs exercise |
| `docs/quickstart.md` | Self-contained walkthrough for anyone who missed the live session |

## Requirements

- Gautschi cluster account with an active SLURM allocation
- Nextflow 25.10.04 (`module load nextflow/25.10.04`)
- Apptainer (available system-wide on Gautschi)

## Blog post

The companion tutorial is published at
https://rcac-bioinformatics.github.io/guide/session7-nextflow/

## Reporting issues

Open an issue on this repository or email rcac-help@purdue.edu.
