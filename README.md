# Race Registration Database (Oracle 19c)

A relational database for road-race event registration, built step by step with Oracle SQL and PL/SQL, then loaded with about 800,000 rows to study how query tuning behaves as data grows.

**Stack:** Oracle Database 19c Enterprise Edition, SQL Developer and SQL*Plus.

## What's inside

- **Schema:** 6 tables (`events`, `routes`, `runners`, `categories`, `registrations`, `results`) with identity primary keys and named constraints (`pk_`, `fk_`, `uk_`, `ck_`).
- **Seed data:** 3 events, 4 routes, 8 categories and a small set of runners, registrations and results.
- **Queries:** ranking with `RANK() OVER`, `LEFT JOIN` anti-join, aggregates with `GROUP BY` / `HAVING`.
- **PL/SQL:** anonymous blocks with `%TYPE` and a function (`get_runner_age`).
- **Performance study:** the same query measured on a small and on a large database, with and without tuning (see below).

## Data model

- `events` has many `routes` (distances, slots, entry fee, start time).
- `runners` register for `routes` through `registrations`, each one in a `category` (gender and age range).
- `results` holds the finish time and status (`FINISHED`, `DNF`, `DSQ`) of a registration.
- Constraints worth noting: unique runner per route, unique bib number per route, and a `CHECK` that a finished result must have a positive time.

## Repository layout

```
admin/         tablespace, user and privileges (run as SYS)
schema/        tables and constraints
seeds/         sample data and the 200k-runner bulk load
queries/       example queries
plsql/         anonymous blocks and functions
performance/   demo query, advisors, tuning and bulk-load scripts
docs/          learning log and performance evidence
```

## How to run

1. As `SYS`: run `admin/001` to `admin/004`. The application password is entered at run time (`&app_password`) and is never stored in the repository.
2. As `race_app`: run `schema/`, then `seeds/001` to `004`, then `queries/` and `plsql/`.
3. Optional, for the performance study: `seeds/900_bulk_load.sql`.

## Performance study

One query, measured at two data sizes. The query counts confirmed registrations from one city, per category, joining three tables.

Small database: 8 runners, 8 registrations. Large database: 200,008 runners, 794,890 registrations (about 136 MB).

| # | Scenario | Cost | Consistent gets | Elapsed | Evidence |
|---|---|---|---|---|---|
| 1 | Small, no tuning | 9 | 20 | 0.051 s | `docs/performance/01_small_before.png` |
| 2 | Small, with indexes | 4 | 12 | 0.018 s | `docs/performance/02_small_after.png` |
| 3 | Large, no tuning | 2,016 | 7,255 | 0.56 s | `docs/performance/03_large_before.png` |
| 4 | Large, with indexes | 916 | 3,236 | 0.563 s | `docs/performance/04_large_after.png` |
| 5 | Large, with materialized view | 4 | 2 | 0.057 s | `docs/performance/05_large_mv.png` |

Method: SQL Developer Autotrace, second execution (warm cache), statistics gathered before each measurement.

### What the numbers show

- **Volume is what hurts.** With no tuning, the same SQL went from cost 9 to 2,016 and from 20 to 7,255 block reads when the data grew.
- **Indexes cut the work by about 55% at both sizes**, but the absolute saving is what grows: 5 cost units and 8 block reads on the small database, against 1,100 cost units and 4,019 block reads per execution on the large one.
- **Wall-clock time did not improve with the indexes** (0.56 s vs 0.563 s), so the evidence here is cost and block reads, not speed.
- **A materialized view is dramatic but narrow.** Cost 4 and 2 block reads, about 10 times faster, but it only answers this exact filter and becomes stale with every new registration. It suits fixed reports, not ad hoc queries on a live system.
- **The advisors are aids, not oracles.** The SQL Tuning Advisor recommended two composite indexes on the small database and nothing on the large one; the SQL Access Advisor recommended the same materialized view at both sizes. The reports are in `docs/performance/advisors/`.

### Scripts

`performance/001_demo_query.sql` is the query. `002` and `003` run the SQL Tuning Advisor (small and large). `010` / `011` create and drop the indexes. `012` / `013` create and drop the materialized view.

## Lessons learned

Errors and what they taught are recorded in [`docs/learning_log.md`](docs/learning_log.md), including a stale cached plan after a bulk load and a `DBMS_RANDOM` condition that Oracle evaluated once per query instead of once per row.