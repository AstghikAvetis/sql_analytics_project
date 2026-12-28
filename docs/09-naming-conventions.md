# Naming conventions

| Object | Convention | Example |
|---|---|---|
| Schemas | lowercase | `dbo` (tables), `mart` (analytics objects) |
| Views | `vw_` + PascalCase | `mart.vw_ProductProfit` |
| Functions | `fn_` + PascalCase | `mart.fn_OrderBalance` |
| Stored procedures | `usp_` + verb + noun | `mart.usp_GetSalesByPerson` |
| Query files | `Q<nn>_<snake_case_topic>.sql` | `Q02_slow_moving_stock.sql` |
| Unit tests | `test <object> <behavior>` | `test fn_OrderBalance subtracts payments` |
| Branches | `feature/<question-id>-<topic>` | `feature/Q04-customer-debts` |
