# Main Pentaho Job — Build and Verify

A real `.kjb` file is intentionally not fabricated here: it must reference the actual local transformation paths and the Pentaho connection configured on the team's machine. Create it in Spoon using these steps:

1. Create a new Job and save as `ecommerce_main_job.kjb` in this folder.
2. Add a Start entry.
3. Add a Transformation entry for `ecommerce_etl.ktr` (source → staging).
4. Add a Transformation entry for `ecommerce_dimension_load.ktr`.
5. Add a Transformation entry for `ecommerce_fact_load.ktr`.
6. Connect Start → staging → dimensions → fact with success hops (green).
7. Configure failure hops to stop the job and mark it failed; do not continue to fact load after dimension failure.
8. Use relative paths within the repository where possible, and ensure the `ecommerce_db` connection exists on the execution machine.
9. Run the job from a clean/known state and capture the job log showing all entries successful.
10. Add the resulting `.kjb` file here and update this guide with the run date and evidence.

Do not enable destructive truncate operations in a production/shared database without confirming the target table and reload strategy.
