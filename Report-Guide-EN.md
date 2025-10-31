# Report Guide

This guide explains how to generate comprehensive reports using the `ttr report` command in TaskTaskRevolution.

> **Related Documentation:**
> - [Query System](./query-system.md) - Querying entities with filters
> - [Search System](./search-system.md) - Full-text search capabilities
> - [CPM Guide](./cpm.md) - Critical Path Method calculations

## Overview

The Report System in TaskTaskRevolution allows you to generate detailed reports about your projects, tasks, resources, and companies. Reports can be exported in multiple formats (JSON, CSV, YAML, PDF) and include advanced filtering, grouping, sorting, and summary statistics.

## Basic Usage

### Generate a Simple Report

```bash
# Generate a task report in JSON format
ttr report generate --type task --format json

# Generate a project report in CSV format
ttr report generate --type project --format csv --output projects.csv

# Generate a resource report in YAML format
ttr report generate --type resource --format yaml --output resources.yaml
```

## Report Types

The report command supports four main report types:

### 1. Task Reports
Generate reports about tasks across your workspace:

```bash
# Basic task report
ttr report generate --type task

# Task report with summary statistics
ttr report generate --type task --summary

# Task report filtered by project
ttr report generate --type task --project WEB-APP --format csv --output tasks.csv
```

### 2. Project Reports
Generate reports about projects:

```bash
# Basic project report
ttr report generate --type project

# Project report filtered by company
ttr report generate --type project --company TECH-001 --format json
```

### 3. Resource Reports
Generate reports about resources:

```bash
# Basic resource report
ttr report generate --type resource

# Resource report filtered by company
ttr report generate --type resource --company TECH-001 --format csv
```

### 4. Company Reports
Generate reports about companies:

```bash
# Basic company report
ttr report generate --type company

# Company report with summary
ttr report generate --type company --summary --format json
```

## Output Formats

Reports can be generated in four different formats:

### JSON Format (Default)
```bash
ttr report generate --type task --format json --output tasks.json
```

### CSV Format
```bash
ttr report generate --type task --format csv --output tasks.csv
```

### YAML Format
```bash
ttr report generate --type task --format yaml --output tasks.yaml
```

### PDF Format
```bash
ttr report generate --type task --format pdf --output tasks.pdf
```

## Filtering

### Simple Filters

Use the `--filter` option to filter reports by field values:

```bash
# Filter tasks by status
ttr report generate --type task --filter "status:Planned"

# Filter by multiple fields
ttr report generate --type task --filter "status:InProgress" --filter "priority:High"
```

### Filter Operators

The filter system supports various operators:

- **Equal** (`:` or `=`): Exact match
- **Not Equal** (`!` or `!=`): Exclude matches
- **Greater Than** (`>`): Numeric/date comparison
- **Less Than** (`<`): Numeric/date comparison
- **Greater Than or Equal** (`>=`): Numeric/date comparison
- **Less Than or Equal** (`<=`): Numeric/date comparison
- **Contains** (`~`): Substring match

```bash
# Tasks with priority greater than or equal to 5
ttr report generate --type task --filter "priority:>=5"

# Tasks containing "login" in name
ttr report generate --type task --filter "name:~login"

# Tasks not in "Completed" status
ttr report generate --type task --filter "status:!=Completed"
```

### Context Filters

Use specific flags for common filtering scenarios:

```bash
# Filter by project
ttr report generate --type task --project WEB-APP

# Filter by company
ttr report generate --type task --company TECH-001 --project WEB-APP

# Filter by resource
ttr report generate --type task --resource DEV-001
```

## Grouping

Group reports by specific fields:

```bash
# Group tasks by status
ttr report generate --type task --group-by status

# Group projects by company
ttr report generate --type project --group-by company_code
```

## Sorting

Sort reports by fields in ascending or descending order:

```bash
# Sort tasks by start date (ascending)
ttr report generate --type task --sort-by start_date --sort-order ascending

# Sort tasks by priority (descending)
ttr report generate --type task --sort-by priority --sort-order descending
```

## Summary Statistics

Include summary statistics in your reports:

```bash
# Generate report with summary
ttr report generate --type task --summary

# Report output includes:
# - Total count
# - Field statistics (count, unique count, min, max, average)
```

## Using Templates

Apply custom templates to format your reports:

```bash
# Generate report using a custom template
ttr report generate --type task --template "custom-template" --format json
```

## Advanced Examples

### Comprehensive Task Report

```bash
# Generate a comprehensive task report with:
# - Filter by project and status
# - Group by priority
# - Sort by start date
# - Include summary
# - Export to CSV
ttr report generate \
  --type task \
  --project WEB-APP \
  --filter "status:InProgress" \
  --group-by priority \
  --sort-by start_date \
  --sort-order ascending \
  --summary \
  --format csv \
  --output task-report.csv
```

### Project Status Report

```bash
# Generate project report for a specific company
ttr report generate \
  --type project \
  --company TECH-001 \
  --filter "status:!=Cancelled" \
  --sort-by start_date \
  --summary \
  --format json \
  --output active-projects.json
```

### Resource Utilization Report

```bash
# Generate resource report grouped by type
ttr report generate \
  --type resource \
  --company TECH-001 \
  --group-by resource_type \
  --summary \
  --format csv \
  --output resource-utilization.csv
```

## Report Output

### Console Output

When no output file is specified, reports are printed to the console:

```
Report generated successfully!
Title: Task Report
Generated at: 2024-01-15 14:30:00
Total records: 42
Execution time: 125ms

Summary:
  Total count: 42
  status: 42 records, 3 unique
  priority: 42 records, 5 unique
```

### File Output

When using `--output`, reports are saved to the specified file:

```bash
ttr report generate --type task --format json --output report.json
```

## Integration with Other Commands

### Using with Query

Reports complement the query system for complex data extraction:

```bash
# Use query for filtering, then generate report
ttr query --entity-type task --query "status=InProgress AND priority>=5" | \
  ttr report generate --type task --format csv --output high-priority-tasks.csv
```

### Using with Search

Combine search results with reports:

```bash
# Search for tasks, then generate report
ttr search "critical bug" --entity-type task | \
  ttr report generate --type task --format json --output search-results.json
```

## Best Practices

1. **Use Summary Statistics**: Always include `--summary` for overview metrics
2. **Specify Output Format**: Choose the format that best fits your needs (CSV for Excel, JSON for APIs)
3. **Filter Early**: Use filters to reduce report size and improve performance
4. **Group Related Data**: Use `--group-by` for categorized reports
5. **Export to Files**: Always use `--output` for large reports to avoid console overflow

## Troubleshooting

### Common Issues

**Report returns empty results:**
- Check that filters match existing data
- Verify project/company codes are correct
- Ensure entities exist in the workspace

**Report generation fails:**
- Check file permissions for output directory
- Verify template exists (if using `--template`)
- Ensure valid filter syntax

**Performance issues:**
- Use filters to limit data
- Avoid grouping on large datasets
- Consider exporting instead of console output

---

**See Also:**
- [Query System Guide](./query-system.md)
- [Search System Guide](./search-system.md)
- [CPM Guide](./cpm.md)

