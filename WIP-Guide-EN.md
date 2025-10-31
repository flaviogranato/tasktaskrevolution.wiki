# Work In Progress (WIP) Guide

This guide explains how to manage Work In Progress limits in TaskTaskRevolution using the `ttr wip` command.

> **Related Documentation:**
> - [Resource Management](./resource-management.md) - Managing resources
> - [Agile Guide](./agile-guide.md) - Kanban WIP limits
> - [Task Management](./task-management.md) - Task assignments

## Overview

Work In Progress (WIP) limits help prevent resource overallocation and improve workflow efficiency by limiting the number of concurrent tasks and projects a resource can handle simultaneously.

The WIP system in TaskTaskRevolution provides:
- Resource-level WIP limits
- Automatic validation during task assignment
- WIP status monitoring
- Conflict detection and prevention

## Setting WIP Limits

### Basic WIP Limits

Set WIP limits for a resource:

```bash
# Set WIP limits for a resource
ttr wip set \
  --resource DEV-001 \
  --max-tasks 5 \
  --max-projects 3 \
  --max-allocation 80
```

**Parameters:**
- `--resource`: Resource code
- `--max-tasks`: Maximum concurrent tasks (default: 5)
- `--max-projects`: Maximum concurrent projects (default: 3)
- `--max-allocation`: Maximum allocation percentage (default: 100)

### Example: Setting Conservative Limits

```bash
# Conservative limits for junior developer
ttr wip set \
  --resource JUNIOR-DEV-001 \
  --max-tasks 3 \
  --max-projects 1 \
  --max-allocation 75
```

### Example: Setting Aggressive Limits

```bash
# Higher limits for senior developer
ttr wip set \
  --resource SENIOR-DEV-001 \
  --max-tasks 8 \
  --max-projects 4 \
  --max-allocation 100
```

## Checking WIP Status

### Single Resource Status

Check WIP status for a specific resource:

```bash
# Check WIP status
ttr wip status --resource DEV-001
```

**Output includes:**
- Current active tasks
- Current allocation percentage
- WIP limits configuration
- WIP status (Within Limits, Approaching Limit, Exceeded)

### Listing All Resources

List WIP status for all resources:

```bash
# List all resources with WIP status
ttr wip list

# Show only resources with WIP limits enabled
ttr wip list --enabled-only

# Filter by status
ttr wip list --status "Within Limits"
```

## WIP Status Values

WIP status can be one of:

- **Within Limits**: Resource is below all WIP limits
- **Approaching Limit**: Resource is close to a limit (80-95% of limit)
- **Exceeded**: Resource has exceeded one or more limits

## How WIP Limits Work

### During Task Assignment

When assigning a task to a resource, the system automatically checks:

1. **Task Limit**: Current active tasks < max concurrent tasks
2. **Project Limit**: Current active projects < max concurrent projects
3. **Allocation Limit**: Current allocation + new allocation ≤ max allocation percentage

```bash
# This will fail if WIP limits are exceeded:
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
# Error: WIP limits exceeded: Resource has reached maximum concurrent tasks limit (5)
```

### Automatic Validation

WIP limits are automatically validated when:
- Assigning resources to tasks
- Updating task assignments
- Creating new task assignments

## Disabling WIP Limits

Disable WIP limits for a resource:

```bash
# Disable WIP limits
ttr wip disable --resource DEV-001
```

**Note:** Disabling WIP limits removes all restrictions, allowing unlimited task assignments. Use with caution.

## WIP Limit Configuration

### Understanding Limits

**Max Tasks**: Maximum number of concurrent active tasks a resource can handle.

```bash
# Developer can work on maximum 5 tasks simultaneously
ttr wip set --resource DEV-001 --max-tasks 5
```

**Max Projects**: Maximum number of concurrent projects a resource can be assigned to.

```bash
# Developer can work on maximum 3 projects simultaneously
ttr wip set --resource DEV-001 --max-projects 3
```

**Max Allocation**: Maximum total allocation percentage across all assignments.

```bash
# Developer's total allocation cannot exceed 80%
ttr wip set --resource DEV-001 --max-allocation 80
```

## Integration with Task Assignment

### Automatic WIP Checking

WIP limits are automatically checked during task assignment:

```bash
# Attempting to assign task
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001

# If WIP limits exceeded:
# Error: WIP limits exceeded: Resource has reached maximum concurrent tasks limit (5). Current active tasks: 5
```

### Checking Before Assignment

Check WIP status before assigning tasks:

```bash
# Check if resource can take more tasks
ttr wip status --resource DEV-001

# Output shows:
# WIP Status: Approaching Limit
# Active Tasks: 4/5
# Current Allocation: 75%
```

## Best Practices

### Setting Appropriate Limits

1. **Start Conservative**: Start with lower limits and increase as needed
2. **Consider Experience**: Senior resources can handle higher limits
3. **Account for Context Switching**: Lower limits reduce context switching overhead
4. **Monitor and Adjust**: Regularly review and adjust limits based on performance
5. **Team Standards**: Consider team-wide standards for consistency

### Monitoring WIP Status

1. **Regular Checks**: Check WIP status regularly, especially before assignments
2. **Dashboard Views**: Use `ttr wip list` for team-wide overview
3. **Status Filters**: Use status filters to identify resources at capacity
4. **Proactive Management**: Address approaching limits before they're exceeded

### Handling WIP Conflicts

1. **Review Assignments**: Review current assignments when limits are exceeded
2. **Prioritize Tasks**: Complete or pause lower-priority tasks
3. **Reallocate Work**: Redistribute tasks to other resources
4. **Adjust Limits**: Temporarily adjust limits if business needs require

## Troubleshooting

### Common Issues

**WIP limits exceeded error:**
- Check current WIP status: `ttr wip status --resource DEV-001`
- Review active task assignments
- Complete or cancel unnecessary tasks
- Increase limits if appropriate: `ttr wip set --resource DEV-001 --max-tasks 6`

**Resource not found:**
- Verify resource code is correct
- Check resource exists: `ttr list resources`
- Ensure resource is in the same company/project context

**Limits not being enforced:**
- Verify WIP limits are enabled: `ttr wip status --resource DEV-001`
- Check limits are set correctly: `ttr wip status --resource DEV-001`
- Ensure task assignment uses WIP validation

**Incorrect allocation calculation:**
- Review all task assignments for the resource
- Check allocation percentages sum correctly
- Verify task statuses (active vs completed)

## Examples

### Setting Up WIP Limits for Team

```bash
# Junior Developer - Conservative limits
ttr wip set \
  --resource JUNIOR-001 \
  --max-tasks 3 \
  --max-projects 1 \
  --max-allocation 75

# Mid-level Developer - Moderate limits
ttr wip set \
  --resource MID-001 \
  --max-tasks 5 \
  --max-projects 2 \
  --max-allocation 80

# Senior Developer - Higher limits
ttr wip set \
  --resource SENIOR-001 \
  --max-tasks 8 \
  --max-projects 4 \
  --max-allocation 100
```

### Monitoring Team WIP Status

```bash
# Check all resources with WIP limits
ttr wip list --enabled-only

# Check resources approaching limits
ttr wip list --status "Approaching Limit"

# Check specific resource
ttr wip status --resource DEV-001
```

### Handling WIP Conflicts

```bash
# 1. Check current status
ttr wip status --resource DEV-001
# Output: Active Tasks: 5/5 (Exceeded)

# 2. Review task assignments
ttr list tasks --resource DEV-001

# 3. Complete or cancel lower-priority tasks
ttr update task --code TASK-005 --status Completed

# 4. Verify limits are now available
ttr wip status --resource DEV-001
# Output: Active Tasks: 4/5 (Within Limits)

# 5. Assign new task
ttr task assign-resource \
  --task TASK-006 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
```

### Adjusting Limits Dynamically

```bash
# Increase limits for high-priority period
ttr wip set \
  --resource DEV-001 \
  --max-tasks 7 \
  --max-projects 4

# After period, restore normal limits
ttr wip set \
  --resource DEV-001 \
  --max-tasks 5 \
  --max-projects 3
```

## Integration with Kanban

WIP limits can be used with Kanban boards:

```bash
# Set WIP limit for Kanban column
ttr agile kanban set-wip-limit \
  --board-id BOARD-001 \
  --column-id "In Progress" \
  --limit 5

# Resource-level WIP limits complement column-level limits
ttr wip set --resource DEV-001 --max-tasks 5
```

## Advanced Usage

### Dynamic WIP Management

```bash
# Script to check and alert on WIP limits
for resource in $(ttr list resources --format json | jq -r '.[].code'); do
  status=$(ttr wip status --resource $resource | grep "WIP Status" | awk '{print $3}')
  if [ "$status" = "Exceeded" ]; then
    echo "Warning: $resource has exceeded WIP limits"
  fi
done
```

---

**See Also:**
- [Resource Management](./resource-management.md) - Managing resources
- [Agile Guide](./agile-guide.md) - Kanban and WIP in agile context
- [Task Management](./task-management.md) - Task assignment and WIP validation

