# Critical Path Method (CPM)

This document explains how CPM is calculated in TaskTaskRevolution and how to use it via the CLI.

> **Related Documentation:**
> - [Task Dependencies Guide](./task-dependencies.md) - Understanding task dependencies
> - [Migration Guide](./migration-guide.md) - API versioning and migration
> - [Query System](./query-system.md) - Querying tasks and projects
> - [Search System](./search-system.md) - Searching across entities

### Concepts

- Early Start (ES): Earliest date a task can start given predecessors.
- Early Finish (EF): ES + task duration.
- Late Finish (LF): Latest date a task can finish without delaying the project.
- Late Start (LS): LF - task duration.
- Total Float: Time a task can slip without impacting the project end (LF - EF or LS - ES).
- Free Float: Time a task can slip without delaying any immediate successor (min(ES successors) - EF).
- Critical Task: Task with total float = 0.

### Engine behavior

- Forward pass computes calculated start/end; ES/EF are recorded from these dates.
- Backward pass computes LS/LF and total/free float using successors and project end.
- Critical path is derived from tasks with zero total float.

### Data sources

- Dependencies are read from `.ttr/dependencies.yaml` (managed by `ttr task link` commands).
- Supported dependency types: FS, SS, FF, SF. Lag/lead are respected.

### CLI usage

Run a dependency summary including CPM data (table):

```bash
ttr task dependency summary --cpm
```

Output JSON instead of table:

```bash
ttr task dependency summary --cpm --format json
```

Apply temporary date constraints during the report:
### Alternative: schedule command

You can also run CPM from the schedule namespace:

```bash
# Table
ttr schedule critical-path --project PROJ-1 --format table

# JSON
ttr schedule critical-path --project PROJ-1 --format json

# Auto scheduling
ttr schedule auto --project PROJ-1 --format table
ttr schedule auto --project PROJ-1 --format json

# Resource leveling (naive, limit parallelism)
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --format table
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --prefer-shortest --prefer-low-successors --format json

# Limit shifts per task (prevents excessive delay on individual tasks)
ttr schedule level-resources --project PROJ-1 --max-parallel 1 --max-shift-per-task 5 --format table
```


```bash
# No earlier than (per task)
ttr task dependency summary --cpm --no-earlier-than TASK-1=2025-01-10 --no-earlier-than TASK-3=2025-01-12

# No later than (per task)
ttr task dependency summary --cpm --no-later-than TASK-5=2025-02-01

# Combine both
ttr task dependency summary --cpm \
  --no-earlier-than TASK-1=2025-01-10 \
  --no-later-than TASK-5=2025-02-01
```

Sample output:

```
Dependency Graph Summary:
  - Total Tasks: 5
  - Total Dependencies: 4
  - Active Dependencies: 4
  - Ready Tasks: 1
  - Has Cycles: false

Critical path:
  TASK-1 → TASK-3 → TASK-5

CPM (ES/EF/LS/LF, Float, Critical):
  Task | ES | EF | LS | LF | Total Float (d) | Critical
  TASK-1 | 2025-01-01 | 2025-01-05 | 2025-01-01 | 2025-01-05 | 0 | yes
  TASK-2 | 2025-01-01 | 2025-01-03 | 2025-01-05 | 2025-01-07 | 2 | no
  ...

CPM Critical path:
  TASK-1 → TASK-3 → TASK-5
```

### Resource Leveling Options

The `level-resources` command implements a naive heuristic algorithm that shifts non-critical tasks to reduce peak concurrency. Available flags:

- `--max-parallel <N>`: Maximum concurrent tasks allowed (default: 1)
- `--prefer-shortest`: Prefer moving shorter-duration tasks when multiple candidates exist
- `--prefer-low-successors`: Prefer moving tasks with fewer successors (reduces cascade effects)
- `--max-shift-per-task <N>`: Maximum days a single task can be shifted (0 = unlimited, default: 0)

The algorithm:
1. Identifies peak concurrency days
2. Selects non-critical tasks on those days using heuristics (float, duration, successors, existing shifts)
3. Shifts tasks one day at a time, respecting `late_finish` constraints
4. Stops when concurrency ≤ max_parallel or no more moves are possible

Output includes:
- Concurrency metrics (before/after, moves)
- Task shifts summary (top 10 in table format, all in JSON)

### Notes and limitations

- Currently the summary prints a table to stdout; JSON output may be added later.
- If no durations are available on tasks, the engine uses default duration from `CalculationConfig`.
- The CPM operates on the in-memory graph built from the simple dependency file; if you maintain advanced task metadata elsewhere, integrate it when available.
- Constraints provided via CLI are transient (for the report session only) and not persisted.
- Resource leveling is heuristic-based and does not guarantee optimal solutions.


