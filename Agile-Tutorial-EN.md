# Agile Tutorial

A comprehensive guide to using TaskTaskRevolution with Agile methodologies (Scrum and Kanban).

## Overview

TaskTaskRevolution provides built-in support for:
- **Sprints** - Time-boxed iterations
- **Kanban Boards** - Visual workflow management
- **Burndown Charts** - Track progress over time
- **Velocity Tracking** - Measure team performance
- **Agile Reports** - Comprehensive agile metrics

## Getting Started with Agile

### Prerequisites

Before setting up Agile workflows:
1. Create a company
2. Create projects
3. Create resources (team members)
4. Create tasks

### Quick Setup

```bash
# 1. Initialize workspace
ttr init --name "Scrum Master" --email "scrum@example.com"

# 2. Create company
ttr create company --name "Agile Team" --code "AGILE"

# 3. Create team members
ttr create resource --name "Alice" --code "DEV-001" \
  --type "Developer" --email "alice@example.com" --company "AGILE"
ttr create resource --name "Bob" --code "DEV-002" \
  --type "Developer" --email "bob@example.com" --company "AGILE"

# 4. Create project
ttr create project --name "Product Backlog" --code "PROD-001" \
  --company "AGILE" --start-date "2025-02-01" --end-date "2025-12-31"
```

## Sprint Management

### Create a Sprint

```bash
ttr agile sprint create \
  --name "Sprint 1" \
  --project "PROD-001" \
  --start-date "2025-02-03" \
  --end-date "2025-02-14" \
  --capacity-hours 320 \
  --team-members "DEV-001,DEV-002"
```

**Parameters:**
- `--name`: Sprint name (e.g., "Sprint 1", "Sprint 2025.02")
- `--project`: Project code
- `--start-date`: Sprint start (YYYY-MM-DD)
- `--end-date`: Sprint end (YYYY-MM-DD)
- `--capacity-hours`: Total team capacity in hours
- `--team-members`: Comma-separated resource codes

### List Sprints

```bash
# List all sprints
ttr agile sprint list

# List sprints for a project
ttr agile sprint list --project PROD-001
```

### Sprint Status

```bash
# Check sprint status
ttr agile sprint status --sprint "Sprint 1"

# Detailed status with metrics
ttr agile sprint status --sprint "Sprint 1" --detailed
```

### Sprint Metrics

```bash
# Get sprint metrics
ttr agile sprint metrics --sprint "Sprint 1"

# Output:
# - Total tasks
# - Completed tasks
# - In progress tasks
# - Remaining hours
# - Velocity
# - Burndown rate
```

## Kanban Management

### Create Kanban Board

Kanban boards are automatically created when you set up a project. Tasks automatically flow through columns based on their status.

### View Kanban Board

```bash
# View kanban board for a project
ttr agile kanban show --project PROD-001

# View with filters
ttr agile kanban show --project PROD-001 --filter "assignee=DEV-001"
```

### Update Task Status (Moves Card)

```bash
# Move task to "In Progress"
ttr update task --code "TASK-001" --project "PROD-001" \
  --company "AGILE" --description "Status: In Progress"

# Or edit task YAML directly to change status field
```

### Kanban Metrics

```bash
# Get kanban metrics
ttr agile kanban metrics --project PROD-001

# Output includes:
# - Cards per column
# - Average time in each column
# - Flow efficiency
# - Blocked items
```

## Burndown Charts

### Generate Burndown Chart

```bash
# Generate burndown for a sprint
ttr agile burndown generate \
  --sprint "Sprint 1" \
  --output burndown.json

# Generate with chart data points
ttr agile burndown generate \
  --sprint "Sprint 1" \
  --format json \
  --output burndown-data.json
```

### View Burndown Data

```bash
# View burndown data
ttr agile burndown show --sprint "Sprint 1"

# Output shows:
# - Ideal burndown line
# - Actual burndown line
# - Remaining work
# - Projected completion
```

## Velocity Tracking

### Calculate Velocity

```bash
# Calculate team velocity
ttr agile velocity calculate \
  --project "PROD-001" \
  --sprints "Sprint 1,Sprint 2,Sprint 3"

# Calculate for specific team
ttr agile velocity calculate \
  --project "PROD-001" \
  --team-members "DEV-001,DEV-002"
```

### Velocity Report

```bash
# Generate velocity report
ttr agile velocity report \
  --project "PROD-001" \
  --output velocity-report.html

# Report includes:
# - Velocity trends
# - Team performance
# - Predictions
```

## Complete Agile Workflow

### Sprint Planning

```bash
#!/bin/bash
# sprint-planning.sh

SPRINT_NAME="Sprint 2"
PROJECT="PROD-001"
START="2025-02-17"
END="2025-02-28"

# 1. Create sprint
ttr agile sprint create \
  --name "$SPRINT_NAME" \
  --project "$PROJECT" \
  --start-date "$START" \
  --end-date "$END" \
  --capacity-hours 320 \
  --team-members "DEV-001,DEV-002"

# 2. Create sprint tasks
ttr create task --name "User Authentication" --code "TASK-010" \
  --project "$PROJECT" --company "AGILE" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001"

ttr create task --name "Payment Integration" --code "TASK-011" \
  --project "$PROJECT" --company "AGILE" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-002"

# 3. Link tasks if needed
ttr link tasks --predecessor "TASK-010" --successor "TASK-011"

# 4. Generate sprint report
ttr agile report sprint --sprint "$SPRINT_NAME" --output sprint-plan.html
```

### Daily Standup Preparation

```bash
#!/bin/bash
# daily-standup.sh

# Get tasks in progress
echo "=== Tasks In Progress ==="
ttr query --entity-type task \
  --query "status=in_progress AND assigned_resources CONTAINS 'DEV-001'"

# Get tasks due today
echo "=== Tasks Due Today ==="
TODAY=$(date +%Y-%m-%d)
ttr query --entity-type task \
  --query "due_date=$TODAY"

# Get blocked tasks
echo "=== Blocked Tasks ==="
ttr query --entity-type task \
  --query "status=blocked"
```

### Sprint Review

```bash
#!/bin/bash
# sprint-review.sh

SPRINT="Sprint 1"
PROJECT="PROD-001"

# 1. Sprint metrics
echo "=== Sprint Metrics ==="
ttr agile sprint metrics --sprint "$SPRINT"

# 2. Burndown chart
echo "=== Generating Burndown ==="
ttr agile burndown generate --sprint "$SPRINT" --output burndown.json

# 3. Completed tasks
echo "=== Completed Tasks ==="
ttr query --entity-type task \
  --query "project=$PROJECT AND status=completed AND due_date>=2025-02-03 AND due_date<=2025-02-14"

# 4. Sprint report
ttr agile report sprint --sprint "$SPRINT" --output sprint-review.html
```

### Sprint Retrospective

```bash
# Generate velocity for planning next sprint
ttr agile velocity calculate --project PROD-001

# Generate comprehensive agile report
ttr agile report comprehensive \
  --project PROD-001 \
  --sprints "Sprint 1,Sprint 2,Sprint 3" \
  --output retrospective-report.html
```

## Kanban Workflow

### Setting Up Kanban

```bash
# 1. Create project
ttr create project --name "Kanban Board" --code "KANBAN-001" \
  --company "AGILE" --start-date "2025-02-01" --end-date "2025-12-31"

# 2. Create tasks with different statuses
ttr create task --name "Backlog Item 1" --code "TASK-K1" \
  --project "KANBAN-001" --company "AGILE" \
  --start-date "2025-02-01" --due-date "2025-02-28"
# Status will be "todo" by default

# 3. View kanban board
ttr agile kanban show --project KANBAN-001
```

### Moving Cards (Task Status Updates)

```bash
# Move to "In Progress"
ttr update task --code "TASK-K1" --project "KANBAN-001" \
  --company "AGILE" --description "Moving to in progress"

# Move to "Review" (update task status via YAML or description)

# Move to "Done"
ttr update task --code "TASK-K1" --project "KANBAN-001" \
  --company "AGILE" --description "Completed"
```

### WIP Limits

```bash
# Set WIP limit for a resource
ttr wip set \
  --resource "DEV-001" \
  --max-tasks 3

# Check WIP status
ttr wip status --resource "DEV-001"

# List all WIP limits
ttr wip list

# Disable WIP limit
ttr wip disable --resource "DEV-001"
```

## Agile Reports

### Sprint Report

```bash
# Generate sprint report
ttr agile report sprint \
  --sprint "Sprint 1" \
  --output sprint-1-report.html

# Report includes:
# - Sprint overview
# - Completed vs planned
# - Burndown chart
# - Team velocity
# - Task breakdown
```

### Velocity Report

```bash
# Velocity trends
ttr agile report velocity \
  --project "PROD-001" \
  --sprints "Sprint 1,Sprint 2,Sprint 3" \
  --output velocity-report.html
```

### Comprehensive Agile Report

```bash
# Full agile report
ttr agile report comprehensive \
  --project "PROD-001" \
  --output agile-report.html

# Includes:
# - All sprints summary
# - Velocity trends
# - Burndown charts
# - Kanban metrics
# - Team performance
```

## Best Practices for Agile

### Sprint Planning

1. **Capacity Planning**
   ```bash
   # Calculate team capacity
   ttr agile sprint create --capacity-hours 320 \
     --team-members "DEV-001,DEV-002"
   ```

2. **Task Sizing**
   - Use consistent task sizes
   - Break down large tasks
   - Estimate in hours or story points

3. **Dependencies**
   ```bash
   # Link dependent tasks before sprint starts
   ttr link tasks --predecessor "TASK-001" --successor "TASK-002"
   ```

### Daily Standups

1. **Quick Status Check**
   ```bash
   # Get my tasks
   ttr query --entity-type task \
     --query "assigned_resources CONTAINS 'DEV-001' AND status!=completed"
   ```

2. **Blockers**
   ```bash
   # Find blocked tasks
   ttr query --entity-type task --query "status=blocked"
   ```

### Sprint Execution

1. **Update Task Status Regularly**
   ```bash
   ttr update task --code "TASK-001" \
     --project "PROD-001" --company "AGILE" \
     --description "50% complete - backend done"
   ```

2. **Track Progress**
   ```bash
   # Daily burndown check
   ttr agile burndown show --sprint "Sprint 1"
   ```

3. **Respect WIP Limits**
   ```bash
   # Check before taking new task
   ttr wip status --resource "DEV-001"
   ```

### Sprint Review & Retrospective

1. **Metrics Collection**
   ```bash
   ttr agile sprint metrics --sprint "Sprint 1"
   ttr agile velocity calculate --project "PROD-001"
   ```

2. **Generate Reports**
   ```bash
   ttr agile report sprint --sprint "Sprint 1"
   ttr agile report comprehensive --project "PROD-001"
   ```

## Example: Two-Week Sprint

```bash
#!/bin/bash
# two-week-sprint-example.sh

COMPANY="AGILE"
PROJECT="PROD-001"
SPRINT="Sprint 3"
START="2025-03-03"
END="2025-03-14"

# Setup Sprint
ttr agile sprint create \
  --name "$SPRINT" \
  --project "$PROJECT" \
  --start-date "$START" \
  --end-date "$END" \
  --capacity-hours 320 \
  --team-members "DEV-001,DEV-002"

# Sprint Backlog Items
ttr create task --name "Implement Login" --code "TASK-020" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001" \
  --description "User login with OAuth2"

ttr create task --name "Profile Page" --code "TASK-021" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-002" \
  --description "User profile management"

ttr create task --name "Settings Page" --code "TASK-022" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "$START" --due-date "$END" \
  --assigned-resources "DEV-001" \
  --description "User settings and preferences"

# Link dependencies
ttr link tasks --predecessor "TASK-020" --successor "TASK-021"
ttr link tasks --predecessor "TASK-020" --successor "TASK-022"

# Daily checks (run this daily)
ttr agile sprint status --sprint "$SPRINT"
ttr agile burndown show --sprint "$SPRINT"

# End of sprint
ttr agile sprint metrics --sprint "$SPRINT"
ttr agile report sprint --sprint "$SPRINT" --output sprint-3-report.html
```

## Integration with Other Features

### CPM and Agile

```bash
# Calculate critical path for sprint tasks
ttr schedule cpm --project PROD-001

# Resource leveling for sprint
ttr schedule level-resources --project PROD-001
```

### Reports and Agile

```bash
# Generate task report filtered by sprint
ttr report generate --type task \
  --filter "project=PROD-001" \
  --format html \
  --output sprint-tasks.html
```

### Query and Agile

```bash
# Find sprint tasks
ttr query --entity-type task \
  --query "project=PROD-001 AND due_date>=2025-03-03 AND due_date<=2025-03-14"

# Find tasks assigned to me
ttr query --entity-type task \
  --query "assigned_resources CONTAINS 'DEV-001' AND status!=completed"
```

## Related Documentation

- [Basic Commands Tutorial](basic-commands-tutorial-EN) - Start here
- [Complete Tutorial](complete-tutorial-EN) - Comprehensive guide
- [Agile Guide](agile-guide-EN) - Detailed agile features
- [WIP Guide](wip-guide-EN) - Work In Progress limits
- [Report Guide](report-guide-EN) - Generating reports

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31  
**Difficulty:** Intermediate



---

[← Back to Home](Home-EN) | [Documentação em Português](Tutorial-Agile-PT)
