# inventory database module

Reference contract for inventory capability tables under commerce platform bootstrap.

## Initialization state

This module is in **initialization state** for greenfield deployments:

1. **Baseline**: `database/ddl/baseline/{engine}/0001_inventory_baseline.sql` contains the consolidated stock, reservation, and movement DDL snapshot.
2. **Migrations**: `database/migrations/{engine}/` carries ordered incremental changes when the inventory contract evolves.
3. **Drift**: run `pnpm db:drift:check` before release.

## Commands

```bash
pnpm run db:validate
pnpm run db:materialize:contract
pnpm run db:plan
pnpm run db:init
pnpm run db:migrate
pnpm run db:seed
pnpm run db:status
pnpm run db:drift:check
```
