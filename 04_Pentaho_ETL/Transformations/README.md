# Pentaho Transformations

- `ecommerce_etl.ktr`: source-to-staging load
- `ecommerce_dimension_load.ktr`: dimension load
- `Fact_Load_Transformation.ktr`: fact load (used by the main job; truncates `dw.fact_orders` before loading, so it is safe to rerun)
