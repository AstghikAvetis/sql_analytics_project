# Spare Parts Export Analytics

**Goal:** Help management see which sales, products and customers need attention: sales performance, profit, customer debts, stock, delivery times and expected sales.

**Dataset:** `SparePartsExport`, a SQL Server practice database for a fictional spare parts export company in the UAE. All data is invented. 15 tables, about 1,050 rows, currency AED. Sales data runs from January 2024 to 20 December 2026, so December 2026 is not a full month.

## Business questions

| ID | Question | Priority |
|---|---|---|
| Q01 | How is each sales person performing month by month? | High |
| Q02 | Which products are tying up money in stock? | Medium |
| Q03 | Which products make the most profit? | High |
| Q04 | Which customers owe us money? | High |
| Q05 | What should we reorder, and how much will it cost? | Medium |
| Q06 | How long does delivery take, by shipping method and country? | Medium |
| Q07 | What sales can we expect in January 2027? | Low |

## Setup

1. Have SQL Server 2016 or newer and SQL Server Management Studio (SSMS) available (already installed in this environment), plus `tSQLt` if you want to run the SQL unit test suite locally.
2. Open `setup/SparePartsExport.sql` and run it (`F5`). **Running it again drops and rebuilds the tables.**
3. In `SparePartsExport`, create the reporting schema (`CREATE SCHEMA mart;`) and review the profiling outputs in `profiling/results/`.
4. Deploy the `mart` layer objects under `src/database/mart/` (views, functions, and stored procedures—including `01_GetSalesByPerson.sql` scoped to 2026 and `04_mart.usp_GetSalesByPerson.sql`).
5. Run the data quality checks in `tests/data-quality/dq_checks.sql`, execute `tests/unit/test_mart.sql` under `tSQLt`, and run the queries in `analysis/queries/01`–`07`.
6. Ensure `.github/workflows/ci-build.yml` is present in the repository so GitHub Actions runs on pushes and pull requests.


## Project Architecture
```mermaid
flowchart TB
    subgraph SRC["Source & Setup"]
        RAW["dbo Tables<br/>15 tables, ~1,050 rows<br/>setup/SparePartsExport.sql"]
        PROF["Data Profiling<br/>profiling/results/*.csv<br/>05-data-profiling-report.md"]
    end

    subgraph MART["mart Schema (src/database/mart)"]
        VW["Views<br/>vw_SalesOrderLines<br/>03_vw_ProductProfit"]
        FN["Functions<br/>fn_ForecastBaseline<br/>fn_OrderBalance"]
        SP["Stored Procedures<br/>01_GetSalesByPerson (2026)<br/>04_mart.usp_GetSalesByPerson"]
    end

    subgraph QA["Verification Gates"]
        DQ["DQ01-DQ08<br/>dq_checks.sql<br/>0 bad rows"]
        UT["Unit Tests<br/>test_mart.sql (tSQLt)"]
    end

    subgraph OUT["Analytics & Docs"]
        Q["Queries Q01-Q07<br/>analysis/queries/"]
        DOCS["Docs & Test Plan<br/>docs/01-11<br/>10-test-plan.md"]
    end

    RAW --> PROF --> DQ
    RAW --> VW & FN & SP
    DQ --> MART
    MART --> UT
    MART --> Q --> DOCS

```

## Status
- **Completed:** `SparePartsExport` load (15 tables, ~1,050 rows), data profiling outputs, `mart` layer objects, analytics queries (`Q01`–`Q07`, including `Q06` Air to Kenya = 9.5 days), `DQ01`–`DQ08` checks (0 bad rows), `tSQLt` unit tests (`tests/unit/test_mart.sql`, 2 of 2 passed), and core documentation (`docs/01`–`11`, `docs/10-test-plan.md`).
- **Remaining / In progress:** Add `.github/workflows/ci-build.yml` (required for beginner submissions) and trigger the first GitHub Actions build run; dashboards (`reports/dashboards`) are not yet included in the archive.


## Author

Astghik Avetisyan
