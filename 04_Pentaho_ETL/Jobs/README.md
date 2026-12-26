# Pentaho Jobs

## Main orchestration job

`ecommerce_main_job.kjb` runs the project ETL pipeline in this order:

1. `ecommerce_etl.ktr` — load the source CSV into `staging.stg_ecommerce_orders`.
2. `ecommerce_dimension_load.ktr` — load the six dimension tables.
3. `Fact_Load_Transformation.ktr` — empty and reload `dw.fact_orders`.

The job was run successfully on 2026-12-26. Validation after execution showed 60 staging rows and 60 fact rows, with all six dimension tables populated.

Note: the exported KJB currently references local Windows paths for the three transformations. When opening it on another computer, update the transformation file paths to the matching local project folder before running the job.
