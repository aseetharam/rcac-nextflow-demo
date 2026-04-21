# Workshop Config Notes

## What the purdue_gautschi profile already provides

The `purdue_gautschi` institutional profile (merged in nf-core/configs PR #1085,
April 14, 2026) handles all Gautschi-specific defaults:

- SLURM executor with the `cpu` partition as the default queue
- Apptainer as the container runtime (do NOT also pass `-profile singularity`, it conflicts)
- iGenomes mirror at `/depot/itap/datasets/igenomes`
- `max_cpus`, `max_memory`, and `max_time` set to the node ceiling (192 cores, 384 GB, 14 days)
- The `--cluster_account` parameter wired to SLURM's `-A` flag

## What workshop.config adds on top

This overlay is designed for a live workshop where attendees share the cluster
and need to inspect intermediate files. It adds four things:

1. **Resource caps** (`process.cpus <= 8`, `process.memory <= 32 GB`). Prevents
   a single attendee from accidentally requesting a full 192-core node, which
   would block others.

2. **`cleanup = false`**. By default some profiles clean up task directories
   after success. We disable that so attendees can browse `work/xx/xxxx/` and
   read `.command.sh`, `.command.log`, and `.exitcode` during the session.

3. **Execution reports**. `report`, `timeline`, `trace`, and `dag` are all
   enabled with timestamped filenames under `reports/`. This lets attendees
   compare runs side by side.

4. **No partition or account overrides**. The overlay intentionally does not
   set `process.queue` or `process.clusterOptions` so that the institutional
   profile and the `--cluster_account` CLI flag remain the single source of
   truth for those values.
