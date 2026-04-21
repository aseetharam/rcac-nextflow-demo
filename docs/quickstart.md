# Quick Start: Nextflow on Gautschi

This guide walks you through running a local hello pipeline and then
`nf-core/demo` on Gautschi. It mirrors the live Genomics Exchange Session 7
workshop and is self-contained for anyone working through it independently.

Companion blog post: https://rcac-bioinformatics.github.io/guide/session7-nextflow/

## Pre-flight checklist

- [ ] Gautschi account is active
- [ ] You know your SLURM allocation name (run `slist` to check)
- [ ] You can SSH into `gautschi.rcac.purdue.edu`

Run the automated check:

```bash
bash scripts/00_preflight.sh
```

All five checks should show `[PASS]`.

## Step 1: Start an interactive session

From a Gautschi login node:

```bash
sinteractive -A <your-account> -p cpu -n 2 --mem=8G -t 2:00:00
```

Replace `<your-account>` with your SLURM allocation.

## Step 2: Set up the working directory

```bash
mkdir -p $RCAC_SCRATCH/nextflow-workshop
cd $RCAC_SCRATCH/nextflow-workshop

module purge
module load nextflow/25.10.04

export NXF_HOME=$RCAC_SCRATCH/nextflow-workshop/.nextflow
export NXF_WORK=$RCAC_SCRATCH/nextflow-workshop/work
export NXF_SINGULARITY_CACHEDIR=$RCAC_SCRATCH/nextflow-workshop/singularity-cache
mkdir -p $NXF_SINGULARITY_CACHEDIR
```

## Step 3: Run the hello pipeline

The hello pipeline is a local `main.nf` in this repository:

```bash
nextflow run ./hello
```

Expected runtime: less than 5 seconds. You should see three greetings
printed to screen.

Try changing the greeting:

```bash
nextflow run ./hello --greeting "Howdy"
```

## Step 4: Run nf-core/demo

```bash
nextflow run nf-core/demo \
    -profile test,purdue_gautschi \
    --cluster_account <your-account> \
    -r 1.1.0 \
    --outdir results-demo
```

Expected runtime: 5-8 minutes.

Wait until you see `Pipeline completed successfully`.

Inspect the results:

```bash
ls results-demo/
ls results-demo/multiqc/
```

## Cleanup

When you are done exploring:

```bash
rm -rf $RCAC_SCRATCH/nextflow-workshop/work
rm -rf $RCAC_SCRATCH/nextflow-workshop/.nextflow
```

To also remove cached container images:

```bash
rm -rf $RCAC_SCRATCH/nextflow-workshop/singularity-cache
```

## Further reading

- [Nextflow and nf-core on RCAC](https://rcac-bioinformatics.github.io/guide/nextflow/)
- [Session 7 blog post](https://rcac-bioinformatics.github.io/guide/session7-nextflow/)
- [nf-core pipelines](https://nf-co.re/pipelines)
- [purdue_gautschi profile](https://nf-co.re/configs/purdue_gautschi)
