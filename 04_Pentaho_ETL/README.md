# Pentaho ETL

- `Jobs/ecommerce_main_job.kjb`: the main job. It runs the three transformations below in order.
- `Transformations/ecommerce_etl.ktr`: loads the source CSV into staging.
- `Transformations/ecommerce_dimension_load.ktr`: loads the six dimension tables.
- `Transformations/Fact_Load_Transformation.ktr`: empties and reloads `dw.fact_orders`.

The main job ran successfully on 2026-12-26. The files use local Windows paths, so update the paths before running the job on another computer. See `Jobs/README.md` for details.
