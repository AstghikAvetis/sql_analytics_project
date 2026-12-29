# ADR-001: Use views in the mart layer

**Status:** Accepted

## Context
The data is small and already loaded. Results should reflect the latest data.

## Decision
Build reusable analysis logic as views, functions and procedures in the mart schema.

## Consequences
+ No refresh jobs.
+ Logic is version-controlled and testable.
- Queries may be slower if the data grows.
