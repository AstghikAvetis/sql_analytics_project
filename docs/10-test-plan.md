# Test plan

| Check | How | Status |
|---|---|---|
| Data loaded completely | Row count per table (15 tables, 1,050 rows) | Passed |
| Missing and impossible values | `05-data-profiling-report.md` | Done |
| Data quality DQ01–DQ07 | `tests/data-quality/dq_checks.sql` | Passed |
| Data quality DQ08 (discount) | Same script | Passed |
| Query results | Q01–Q05 and Q07 compared with totals calculated from the load script data | Checked |
| Q06 averages | Use `1.0 *` so decimals are kept; spot check Air to Kenya = 9.5 days | Passed |
| Unit tests | `tests/unit/test_mart.sql` (needs tSQLt installed) | Passed 2 of 2 |
| Project build | GitHub Actions `ci-build.yml` | Passed |
