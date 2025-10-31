# Agile Guide

This guide explains how to use agile methodologies (Scrum and Kanban) in TaskTaskRevolution using the `ttr agile` command.

> **Related Documentation:**
> - [WIP Guide](./wip-guide.md) - Work In Progress limits
> - [Task Management](./task-management.md) - Managing tasks
> - [Resource Management](./resource-management.md) - Managing resources

## Overview

The Agile system in TaskTaskRevolution provides comprehensive support for Scrum and Kanban methodologies, including:
- Sprint management
- Kanban board management
- Burndown chart generation
- Velocity tracking
- Agile reporting and dashboards

## Sprint Management

### Creating a Sprint

Create a new sprint for a project:

```bash
# Create a new sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  --capacity 80 \
  --team-members "DEV-001,DEV-002,DEV-003"
```

**Parameters:**
- `--name`: Sprint name
- `--project`: Project code
- `--start-date`: Sprint start date (YYYY-MM-DD)
- `--end-date`: Sprint end date (YYYY-MM-DD)
- `--capacity`: Sprint capacity in story points (optional)
- `--team-members`: Comma-separated list of resource codes (optional)

### Starting a Sprint

Start an existing sprint:

```bash
# Start a sprint
ttr agile sprint start --sprint-id SPRINT-001
```

### Completing a Sprint

Mark a sprint as completed:

```bash
# Complete a sprint
ttr agile sprint complete --sprint-id SPRINT-001
```

### Listing Sprints

List all sprints for a project:

```bash
# List all sprints
ttr agile sprint list

# List sprints for a specific project
ttr agile sprint list --project WEB-APP

# List sprints by status
ttr agile sprint list --status Active
```

### Showing Sprint Details

View detailed information about a sprint:

```bash
# Show sprint details
ttr agile sprint show --sprint-id SPRINT-001
```

### Managing Sprint Goals

Add goals to a sprint:

```bash
# Add a goal to a sprint
ttr agile sprint add-goal \
  --sprint-id SPRINT-001 \
  --goal "Complete authentication module"
```

### Adding Tasks to Sprint

Add tasks to a sprint:

```bash
# Add a task to a sprint
ttr agile sprint add-task \
  --sprint-id SPRINT-001 \
  --task-id TASK-001
```

## Kanban Board Management

### Creating a Kanban Board

Create a new Kanban board for a project:

```bash
# Create a Kanban board
ttr agile kanban create \
  --name "Development Board" \
  --project WEB-APP \
  --default
```

**Parameters:**
- `--name`: Board name
- `--project`: Project code
- `--default`: Set as default board for the project (optional)

### Listing Kanban Boards

List all Kanban boards:

```bash
# List all boards
ttr agile kanban list

# List boards for a specific project
ttr agile kanban list --project WEB-APP
```

### Showing Board Details

View detailed information about a Kanban board:

```bash
# Show board details
ttr agile kanban show --board-id BOARD-001
```

### Moving Tasks Between Columns

Move tasks between Kanban columns:

```bash
# Move task from "To Do" to "In Progress"
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "To Do" \
  --to "In Progress"
```

### Setting WIP Limits

Set Work In Progress (WIP) limits for a Kanban column:

```bash
# Set WIP limit of 5 for "In Progress" column
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5
```

## Burndown Charts

### Generating Burndown Charts

Generate a burndown chart for a sprint:

```bash
# Generate burndown chart in JSON format
ttr agile burndown generate \
  --sprint-id SPRINT-001 \
  --format json

# Generate in CSV format
ttr agile burndown generate \
  --sprint-id SPRINT-001 \
  --format csv \
  --output burndown.csv
```

### Sprint Health

Check sprint health metrics:

```bash
# Show sprint health
ttr agile burndown health --sprint-id SPRINT-001
```

**Metrics included:**
- Remaining story points
- Completion rate
- Velocity trend
- Goal completion percentage

### Predicting Sprint Completion

Predict if sprint will complete on time:

```bash
# Predict sprint completion
ttr agile burndown predict --sprint-id SPRINT-001
```

## Velocity Tracking

### Showing Team Velocity

View team velocity:

```bash
# Show team velocity
ttr agile velocity show --team-id TEAM-001
```

### Generating Velocity Reports

Generate velocity reports:

```bash
# Generate velocity report in JSON format
ttr agile velocity report \
  --team-id TEAM-001 \
  --format json

# Generate in CSV format
ttr agile velocity report \
  --team-id TEAM-001 \
  --format csv \
  --output velocity.csv
```

### Velocity Trends

View velocity trends over time:

```bash
# Show velocity trend
ttr agile velocity trend --team-id TEAM-001
```

### Analyzing Velocity Patterns

Analyze velocity patterns:

```bash
# Analyze velocity patterns
ttr agile velocity analyze --team-id TEAM-001
```

**Analysis includes:**
- Velocity stability
- Trend patterns
- Anomaly detection
- Recommendations

## Agile Reporting

### Sprint Reports

Generate sprint reports:

```bash
# Generate sprint report
ttr agile report sprint \
  --sprint-id SPRINT-001 \
  --format json \
  --output sprint-report.json
```

### Velocity Reports

Generate velocity reports:

```bash
# Generate velocity report
ttr agile report velocity \
  --team-id TEAM-001 \
  --format json \
  --output velocity-report.json
```

### Kanban Reports

Generate Kanban board reports:

```bash
# Generate Kanban report
ttr agile report kanban \
  --board-id BOARD-001 \
  --format json \
  --output kanban-report.json
```

### Agile Dashboard

Generate comprehensive agile dashboard:

```bash
# Generate dashboard for all projects
ttr agile report dashboard --format json

# Generate dashboard for specific project
ttr agile report dashboard \
  --project WEB-APP \
  --format json \
  --output dashboard.json
```

## Sprint Workflow

### Complete Sprint Workflow

```bash
# 1. Create sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14"

# 2. Add goals
ttr agile sprint add-goal --sprint-id SPRINT-001 --goal "Complete login feature"
ttr agile sprint add-goal --sprint-id SPRINT-001 --goal "Implement API endpoints"

# 3. Add tasks
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-001
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-002

# 4. Start sprint
ttr agile sprint start --sprint-id SPRINT-001

# 5. Monitor progress
ttr agile burndown health --sprint-id SPRINT-001

# 6. Generate burndown chart
ttr agile burndown generate --sprint-id SPRINT-001 --format json

# 7. Complete sprint
ttr agile sprint complete --sprint-id SPRINT-001
```

## Kanban Workflow

### Complete Kanban Workflow

```bash
# 1. Create Kanban board
ttr agile kanban create \
  --name "Development Board" \
  --project WEB-APP \
  --default

# 2. Set WIP limits
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5

ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "Review" \
  --limit 3

# 3. Move tasks through workflow
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "To Do" \
  --to "In Progress"

# 4. Generate Kanban report
ttr agile report kanban \
  --board-id BOARD-001 \
  --format json
```

## Best Practices

### Sprint Management
1. **Plan Capacity Carefully**: Set realistic sprint capacity based on team velocity
2. **Define Clear Goals**: Use sprint goals to focus team efforts
3. **Regular Monitoring**: Check sprint health regularly during sprint
4. **Adapt During Sprint**: Adjust scope if needed based on progress
5. **Use Burndown Charts**: Monitor daily progress with burndown charts

### Kanban
1. **Set Appropriate WIP Limits**: Balance throughput and queue management
2. **Visualize Workflow**: Use Kanban boards to visualize task flow
3. **Monitor Flow**: Track time tasks spend in each column
4. **Optimize Columns**: Adjust columns based on team workflow
5. **Regular Reviews**: Review and optimize board configuration regularly

### Velocity Tracking
1. **Track Consistently**: Track velocity across all sprints
2. **Analyze Trends**: Use velocity trends to identify patterns
3. **Account for Context**: Consider context when analyzing velocity
4. **Use for Planning**: Use historical velocity for sprint planning
5. **Improve Predictability**: Work to stabilize velocity over time

## Troubleshooting

### Common Issues

**Sprint not found:**
- Verify sprint ID is correct
- Check sprint exists in the project
- Ensure project code is valid

**Cannot add task to sprint:**
- Verify task exists
- Check task is not already in another sprint
- Ensure task is in the same project

**WIP limit exceeded:**
- Check current WIP status
- Move tasks to other columns
- Adjust WIP limits if needed

**Velocity data missing:**
- Ensure sprints are completed
- Check sprint data includes story points
- Verify team assignments are correct

## Examples

### Setting Up Agile Project

```bash
# 1. Create project
ttr create project --name "Web App" --code WEB-APP --company TECH-001

# 2. Create Kanban board
ttr agile kanban create --name "Main Board" --project WEB-APP --default

# 3. Create first sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project WEB-APP \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  --capacity 40

# 4. Add tasks to sprint
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-001
ttr agile sprint add-task --sprint-id SPRINT-001 --task-id TASK-002

# 5. Start sprint
ttr agile sprint start --sprint-id SPRINT-001
```

### Daily Standup Workflow

```bash
# Check sprint health
ttr agile burndown health --sprint-id SPRINT-001

# View burndown chart
ttr agile burndown generate --sprint-id SPRINT-001 --format json

# Move tasks on Kanban board
ttr agile kanban move-task \
  --board-id BOARD-001 \
  --task-id TASK-001 \
  --from "In Progress" \
  --to "Review"
```

### Sprint Review

```bash
# Generate sprint report
ttr agile report sprint \
  --sprint-id SPRINT-001 \
  --format json \
  --output sprint-review.json

# Complete sprint
ttr agile sprint complete --sprint-id SPRINT-001

# View team velocity
ttr agile velocity show --team-id TEAM-001
```

---

**See Also:**
- [WIP Guide](./wip-guide.md) - Managing Work In Progress limits
- [Task Management](./task-management.md) - Managing tasks
- [Report Guide](./report-guide.md) - Generating reports

