# Link and Unlink Guide

This guide explains how to create and manage task dependencies using the `ttr link` and `ttr unlink` commands in TaskTaskRevolution.

> **Related Documentation:**
> - [CPM Guide](./cpm.md) - Critical Path Method calculations using dependencies
> - [Task Dependencies](./task-dependencies.md) - Understanding task dependencies
> - [Task Management](#task-management.md) - Complete task management guide

## Overview

The Link/Unlink system allows you to establish relationships between tasks, creating dependencies that are used for:
- Critical Path Method (CPM) calculations
- Project scheduling
- Task ordering and sequencing
- Dependency management

Dependencies are stored in `.ttr/dependencies.yaml` and can be queried using the `ttr task dependency summary` command.

## Basic Usage

### Linking Tasks

Link two tasks to create a dependency:

```bash
# Link task TASK-001 to depend on TASK-002
ttr link tasks \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

**Alternative syntax using task command:**
```bash
# Using task link subcommand
ttr task link \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

### Unlinking Tasks

Remove a dependency between two tasks:

```bash
# Unlink task TASK-001 from TASK-002
ttr unlink tasks \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

**Alternative syntax using task command:**
```bash
# Using task unlink subcommand
ttr task unlink \
  --from TASK-001 \
  --to TASK-002 \
  --project WEB-APP \
  --company TECH-001
```

## Dependency Types

TaskTaskRevolution supports four types of task dependencies:

### 1. Finish-to-Start (FS)
The dependent task cannot start until the predecessor task finishes.

```bash
# Task B cannot start until Task A finishes
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
```

### 2. Start-to-Start (SS)
The dependent task cannot start until the predecessor task starts.

```bash
# Task B cannot start until Task A starts
# (Requires additional configuration)
```

### 3. Finish-to-Finish (FF)
The dependent task cannot finish until the predecessor task finishes.

```bash
# Task B cannot finish until Task A finishes
# (Requires additional configuration)
```

### 4. Start-to-Finish (SF)
The dependent task cannot finish until the predecessor task starts.

```bash
# Task B cannot finish until Task A starts
# (Requires additional configuration)
```

**Note:** Currently, the basic link command creates Finish-to-Start (FS) dependencies. Advanced dependency types (SS, FF, SF) are configured in the dependencies.yaml file directly or through the `ttr task dependency` commands.

## Dependency Management

### Viewing Dependencies

View all dependencies for a project:

```bash
# View dependency summary including CPM data
ttr task dependency summary --cpm --project WEB-APP --company TECH-001

# View dependencies as JSON
ttr task dependency summary --format json --project WEB-APP --company TECH-001
```

### Understanding Dependency Direction

When you link tasks:
- `--from TASK-A --to TASK-B` means "TASK-A depends on TASK-B"
- TASK-A cannot start until TASK-B finishes (for FS dependencies)
- TASK-B is the predecessor, TASK-A is the successor

```bash
# Example: Login task depends on Database setup
ttr link tasks \
  --from LOGIN-001 \
  --to DB-SETUP-001 \
  --project WEB-APP \
  --company TECH-001

# This means: LOGIN-001 cannot start until DB-SETUP-001 finishes
```

## Common Workflows

### Building a Dependency Chain

Create a sequence of task dependencies:

```bash
# Step 1: Database setup must complete first
ttr link tasks --from API-DEV --to DB-SETUP --project WEB-APP --company TECH-001

# Step 2: API development depends on database
ttr link tasks --from FRONTEND --to API-DEV --project WEB-APP --company TECH-001

# Step 3: Frontend depends on API
ttr link tasks --from TESTING --to FRONTEND --project WEB-APP --company TECH-001

# Result: DB-SETUP → API-DEV → FRONTEND → TESTING
```

### Managing Parallel Work

Unlink tasks when parallelization is possible:

```bash
# Initially linked, but tasks can run in parallel
ttr unlink tasks \
  --from FEATURE-A \
  --to FEATURE-B \
  --project WEB-APP \
  --company TECH-001
```

### Reordering Dependencies

To change dependency order, unlink and relink:

```bash
# Remove old dependency
ttr unlink tasks --from TASK-C --to TASK-A --project WEB-APP --company TECH-001

# Create new dependency
ttr link tasks --from TASK-C --to TASK-B --project WEB-APP --company TECH-001
```

## Integration with CPM

Dependencies created with link/unlink are automatically used by the Critical Path Method:

```bash
# Create dependencies
ttr link tasks --from TASK-2 --to TASK-1 --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-3 --to TASK-2 --project PROJ-1 --company COMP-1

# Calculate critical path
ttr schedule critical-path --project PROJ-1 --format table

# The CPM calculation uses these dependencies to:
# - Calculate Early Start/Finish dates
# - Calculate Late Start/Finish dates
# - Identify critical tasks
# - Calculate float/slack
```

See [CPM Guide](./cpm.md) for detailed information about critical path calculations.

## Dependency Files

Dependencies are stored in `.ttr/dependencies.yaml`:

```yaml
dependencies:
  - from: "TASK-001"
    to: "TASK-002"
    type: "FS"  # Finish-to-Start
    lag: 0      # Optional lag/lead in days
  - from: "TASK-003"
    to: "TASK-001"
    type: "FS"
    lag: 2      # 2 days lag after TASK-001 finishes
```

**Note:** While you can edit this file directly, using `ttr link` and `ttr unlink` commands is recommended to ensure consistency and avoid circular dependencies.

## Circular Dependency Prevention

TaskTaskRevolution automatically detects and prevents circular dependencies:

```bash
# This will fail if it creates a circular dependency:
ttr link tasks --from TASK-A --to TASK-B --project PROJ-1 --company COMP-1
# Error: Circular dependency detected: TASK-A → TASK-B → ... → TASK-A
```

The system performs a depth-first search to detect cycles before creating dependencies.

## Best Practices

1. **Plan Before Linking**: Understand your task sequence before creating dependencies
2. **Use Descriptive Task Codes**: Clear task codes make dependencies easier to manage
3. **Keep Dependencies Simple**: Avoid over-complicated dependency graphs
4. **Regular Review**: Periodically review and update dependencies as projects evolve
5. **Combine with CPM**: Use dependencies with CPM to optimize project schedules

## Troubleshooting

### Common Issues

**"Task not found" error:**
- Verify task codes are correct
- Ensure tasks exist in the specified project
- Check project and company codes

**"Circular dependency detected" error:**
- Review your dependency chain
- Unlink unnecessary dependencies
- Reorganize task sequence

**Dependencies not showing in CPM:**
- Verify dependencies are in `.ttr/dependencies.yaml`
- Check that task codes match exactly
- Ensure project context is correct

**Link command succeeds but dependency not saved:**
- Check file permissions on `.ttr/dependencies.yaml`
- Verify project structure is correct
- Check for errors in console output

## Examples

### Simple Linear Dependencies

```bash
# Create a simple chain: A → B → C
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-C --to TASK-B --project PROJ-1 --company COMP-1

# View the chain
ttr task dependency summary --project PROJ-1 --company COMP-1
```

### Complex Dependency Graph

```bash
# Multiple dependencies from one task
ttr link tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-C --to TASK-A --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-D --to TASK-A --project PROJ-1 --company COMP-1

# Multiple dependencies to one task
ttr link tasks --from TASK-E --to TASK-B --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-E --to TASK-C --project PROJ-1 --company COMP-1
ttr link tasks --from TASK-E --to TASK-D --project PROJ-1 --company COMP-1
```

### Removing Dependencies

```bash
# Remove a specific dependency
ttr unlink tasks --from TASK-B --to TASK-A --project PROJ-1 --company COMP-1

# Remove all dependencies from a task (one by one)
# First, view dependencies to see what needs to be removed
ttr task dependency summary --project PROJ-1 --company COMP-1
# Then unlink each dependency
```

---

**See Also:**
- [CPM Guide](./cpm.md) - Using dependencies for critical path calculations
- [Task Dependencies](./task-dependencies.md) - Detailed dependency documentation
- [Task Management](#task-management.md) - Complete task management

