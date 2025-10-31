# Complete Tutorial

A comprehensive guide covering all aspects of TaskTaskRevolution, from basic operations to advanced features.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Entity Management](#entity-management)
3. [Advanced Features](#advanced-features)
4. [Workflows](#workflows)
5. [Best Practices](#best-practices)

## Getting Started

### Initial Setup

```bash
# Initialize with full configuration
ttr init \
  --name "Project Manager" \
  --email "pm@example.com" \
  --company-name "Tech Solutions Inc" \
  --timezone "America/Sao_Paulo" \
  --work-hours-start "09:00" \
  --work-hours-end "18:00" \
  --work-days "monday,tuesday,wednesday,thursday,friday"
```

### Workspace with Examples

For a faster start with sample data:

```bash
ttr workspace init --with-examples
```

This creates sample companies, projects, tasks, and resources to explore.

## Entity Management

### Companies

Companies are the top-level organizational structure.

#### Create Company

```bash
ttr create company \
  --name "Acme Corporation" \
  --code "ACME" \
  --description "Global technology solutions provider"
```

#### Advanced: Company with Budget

```bash
# Create company via company.yaml file
# Edit companies/ACME/company.yaml directly
```

### Projects

Projects organize work within companies.

#### Create Project (Basic)

```bash
ttr create project \
  --name "E-Commerce Platform" \
  --code "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31" \
  --description "Build new e-commerce platform"
```

#### Create Project with Budget

```bash
ttr create project \
  --name "E-Commerce Platform" \
  --code "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31" \
  --budget 500000 \
  --currency "USD"
```

#### Create Project from Template

```bash
ttr create project \
  --name "Mobile App" \
  --code "MOBILE-001" \
  --company "ACME" \
  --start-date "2025-03-01" \
  --end-date "2025-09-30" \
  --template "mobile-app" \
  --template-vars "app_name=MyApp,platform=ios,android"
```

#### List Projects with Filters

```bash
# All projects
ttr list projects

# Projects in a company
ttr list projects --company ACME

# Use query for advanced filtering
ttr query --entity-type project --query "status=active AND budget>100000"
```

#### Update Project

```bash
ttr update project \
  --code "ECOMM-001" \
  --company "ACME" \
  --name "E-Commerce Platform v2" \
  --end-date "2026-01-31" \
  --description "Updated scope and timeline"
```

### Tasks

Tasks are work items within projects.

#### Create Task (Basic)

```bash
ttr create task \
  --name "Design User Interface" \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --due-date "2025-02-28" \
  --description "Design UI components for checkout flow"
```

#### Create Task with Multiple Resources

```bash
ttr create task \
  --name "Implement Payment Gateway" \
  --code "TASK-002" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-03-01" \
  --due-date "2025-03-31" \
  --assigned-resources "DEV-001,DEV-002,QA-001"
```

#### Create Task via Task Subcommand

```bash
ttr task create \
  --name "Setup Database" \
  --code "TASK-003" \
  --project "ECOMM-001" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --due-date "2025-02-15"
```

#### List Tasks

```bash
# All tasks
ttr list tasks

# Tasks in a project
ttr list tasks --project ECOMM-001

# Tasks in a company
ttr list tasks --company ACME

# Combined filters
ttr list tasks --project ECOMM-001 --company ACME
```

#### Update Task

```bash
ttr update task \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME" \
  --due-date "2025-03-05" \
  --description "Extended scope: include mobile responsive design"
```

#### Describe Task

```bash
ttr task describe \
  --code "TASK-001" \
  --project "ECOMM-001" \
  --company "ACME"
```

### Resources

Resources are people who work on projects.

#### Create Resource

```bash
ttr create resource \
  --name "Jane Smith" \
  --code "DEV-001" \
  --type "Senior Developer" \
  --email "jane@acme.com" \
  --company "ACME" \
  --description "Full-stack developer with 10 years experience"
```

#### Create Resource with Dates

```bash
ttr create resource \
  --name "John Doe" \
  --code "DEV-002" \
  --type "Developer" \
  --email "john@acme.com" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-12-31"
```

#### Resource Management

```bash
# Add time off
ttr resource time-off \
  --resource "DEV-001" \
  --start-date "2025-06-01" \
  --end-date "2025-06-07" \
  --hours 40 \
  --description "Summer vacation"

# Add vacation
ttr resource vacation \
  --resource "DEV-001" \
  --start-date "2025-12-20" \
  --end-date "2026-01-05" \
  --description "Year-end vacation" \
  --with-compensation

# Update resource
ttr update resource \
  --code "DEV-001" \
  --company "ACME" \
  --type "Lead Developer" \
  --email "jane.smith@acme.com"

# Deactivate resource
ttr resource deactivate --code "DEV-002"
```

## Advanced Features

### Task Dependencies

Link tasks to create dependencies:

```bash
# Link tasks (Finish-to-Start by default)
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002"

# Link with specific dependency type
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002" \
  --type "FS"  # Finish-to-Start (default)
  # Other types: SS (Start-to-Start), FF (Finish-to-Finish), SF (Start-to-Finish)

# Link with lag
ttr link tasks \
  --predecessor "TASK-001" \
  --successor "TASK-002" \
  --lag-days 2
```

### Query System

Find entities with powerful queries:

```bash
# Find all active projects
ttr query --entity-type project --query "status=active"

# Find tasks due this month
ttr query --entity-type task --query "due_date>=2025-02-01 AND due_date<=2025-02-28"

# Complex query
ttr query --entity-type task \
  --query "project=ECOMM-001 AND assigned_resources CONTAINS 'DEV-001' AND status!=completed"

# Output as JSON
ttr query --entity-type project --query "budget>100000" --format json
```

### Search System

Full-text search across all files:

```bash
# Search for text
ttr search "payment gateway"

# Search in specific entity type
ttr search "database" --entity-type task

# Case-sensitive search
ttr search "Payment" --case-sensitive

# Regex search
ttr search "TASK-\d+" --regex

# Search with context
ttr search "bug fix" --context-lines 5
```

### Reports

Generate comprehensive reports:

```bash
# Task report
ttr report generate \
  --type task \
  --format html \
  --output tasks-report.html

# Project report with filters
ttr report generate \
  --type project \
  --format csv \
  --filter "company=ACME" \
  --group-by status \
  --sort-by end_date

# Resource report
ttr report generate \
  --type resource \
  --format json \
  --output resources-report.json

# Company report with summary
ttr report generate \
  --type company \
  --format html \
  --include-summary
```

### Templates

Use project templates for quick setup:

```bash
# List available templates
ttr template list

# Show template details
ttr template show mobile-app

# Create project from template
ttr create project \
  --name "New Mobile App" \
  --code "MOBILE-002" \
  --company "ACME" \
  --start-date "2025-04-01" \
  --end-date "2025-10-31" \
  --template "mobile-app" \
  --template-vars "app_name=MyApp,platform=ios"
```

### Critical Path Method (CPM)

Calculate and view critical paths:

```bash
# Get dependency summary
ttr task dependency summary \
  --project "ECOMM-001" \
  --cpm

# View critical path
ttr schedule cpm --project "ECOMM-001"

# Resource leveling
ttr schedule level-resources --project "ECOMM-001"
```

### Timezone Management

Manage global teams:

```bash
# Set timezone for a resource
ttr timezone set \
  --resource "DEV-001" \
  --timezone "America/New_York"

# Convert times
ttr timezone convert \
  --from "UTC" \
  --to "America/Sao_Paulo" \
  --time "2025-02-01 14:00:00"

# List timezones
ttr timezone list
```

### Budget Management

Manage project budgets:

```bash
# Create a budget for a project
ttr budget create \
  --project "ECOMM-001" \
  --company "ACME" \
  --amount 500000 \
  --currency "USD"

# Show budget details
ttr budget show \
  --project "ECOMM-001" \
  --company "ACME"

# Check budget status (with alerts)
ttr budget status \
  --project "ECOMM-001" \
  --company "ACME"

# Update budget amount
ttr budget update \
  --project "ECOMM-001" \
  --company "ACME" \
  --amount 600000

# List all budgets
ttr budget list --company ACME
```

### Cost Management

Track and manage project costs:

```bash
# Add a cost entry
ttr cost add \
  --resource "DEV-001" \
  --project "ECOMM-001" \
  --amount 150.00 \
  --cost-type hourly \
  --description "Development work"

# Add cost for specific task
ttr cost add \
  --resource "DEV-001" \
  --project "ECOMM-001" \
  --task "TASK-001" \
  --amount 500.00 \
  --cost-type fixed \
  --description "Feature implementation"

# Calculate total costs for a project
ttr cost calculate --project "ECOMM-001"

# Generate cost report
ttr cost report \
  --project "ECOMM-001" \
  --format html

# Manage budget via cost command
ttr cost budget set \
  --project "ECOMM-001" \
  --amount 500000 \
  --currency "USD"

# Check budget status
ttr cost budget status --project "ECOMM-001"
```

### Data Validation

Validate your workspace regularly:

```bash
# Basic validation (checks all entities)
ttr validate

# Strict validation (additional checks)
ttr validate --strict

# Validate specific entity type
ttr validate --entity-type task

# Validate specific file
ttr validate --file companies/ACME/company.yaml

# Verbose output
ttr validate --verbose
```

Validation checks include:
- **Data Integrity**: Missing fields, invalid values
- **Reference Consistency**: Valid company/project/task references
- **Business Rules**: Date ranges, constraints
- **Schema Compliance**: YAML structure correctness
- **Deprecated Fields**: Warns about old API versions

## Workflows

### Complete Project Setup Workflow

```bash
#!/bin/bash
# complete-setup.sh

COMPANY="ACME"
PROJECT="ECOMM-001"

# 1. Create company
ttr create company --name "Acme Corp" --code "$COMPANY"

# 2. Create team
ttr create resource --name "Alice" --code "DEV-001" \
  --type "Developer" --email "alice@acme.com" --company "$COMPANY"

ttr create resource --name "Bob" --code "DEV-002" \
  --type "Developer" --email "bob@acme.com" --company "$COMPANY"

ttr create resource --name "Carol" --code "DSG-001" \
  --type "Designer" --email "carol@acme.com" --company "$COMPANY"

# 3. Create project
ttr create project --name "E-Commerce" --code "$PROJECT" \
  --company "$COMPANY" --start-date "2025-02-01" --end-date "2025-12-31"

# 4. Create tasks
ttr create task --name "Design UI" --code "TASK-001" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-02-01" --due-date "2025-02-28" \
  --assigned-resources "DSG-001"

ttr create task --name "Backend API" --code "TASK-002" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-03-01" --due-date "2025-03-31" \
  --assigned-resources "DEV-001"

ttr create task --name "Frontend" --code "TASK-003" \
  --project "$PROJECT" --company "$COMPANY" \
  --start-date "2025-04-01" --due-date "2025-04-30" \
  --assigned-resources "DEV-002"

# 5. Link tasks
ttr link tasks --predecessor "TASK-001" --successor "TASK-002"
ttr link tasks --predecessor "TASK-002" --successor "TASK-003"

# 6. Generate report
ttr report generate --type project --format html --output report.html

echo "✅ Project setup complete!"
```

### Daily Workflow

```bash
# Morning: Check what's due today
ttr query --entity-type task \
  --query "due_date=2025-02-15 AND status!=completed"

# Update task progress
ttr update task --code "TASK-001" --project "ECOMM-001" \
  --company "ACME" --description "50% complete - backend endpoints done"

# End of day: Generate daily report
ttr report generate --type task --format html \
  --filter "assigned_resources CONTAINS 'DEV-001'" \
  --output daily-report.html
```

### Project Closure Workflow

```bash
# 1. Complete all tasks
# (Mark tasks as completed via YAML or update commands)

# 2. Generate final report
ttr report generate --type project \
  --project "ECOMM-001" \
  --format pdf \
  --include-summary \
  --output final-report.pdf

# 3. Archive project
ttr project cancel --code "ECOMM-001" --company "ACME"
```

## Best Practices

### Naming Conventions

- **Company codes**: Short, uppercase (e.g., `ACME`, `TECH`)
- **Project codes**: Descriptive prefix + number (e.g., `ECOMM-001`, `MOBILE-001`)
- **Task codes**: Project prefix + number (e.g., `ECOMM-TASK-001`)
- **Resource codes**: Type prefix + number (e.g., `DEV-001`, `DSG-001`, `MGR-001`)

### Date Management

- Always use `YYYY-MM-DD` format
- Be consistent with timezones
- Set realistic due dates
- Review and update dates regularly

### Resource Allocation

- Don't overallocate resources
- Use WIP limits: `ttr wip set --resource DEV-001 --max-tasks 3`
- Check availability before assigning
- Consider time off and vacations

### Task Dependencies

- Create dependencies early
- Use appropriate dependency types (FS, SS, FF, SF)
- Add lag/lead time when needed
- Validate dependency graph regularly

### Reporting

- Generate reports regularly
- Use different formats for different audiences
- Include summaries for executives
- Keep historical reports

## Troubleshooting

### Common Issues

**Entity not found:**
```bash
# Verify it exists
ttr list projects --company ACME

# Check spelling
ttr list companies
```

**Date format errors:**
```bash
# Always use YYYY-MM-DD
# Wrong: 02/15/2025
# Correct: 2025-02-15
```

**Circular dependencies:**
```bash
# Validate before saving
ttr task dependency validate --project ECOMM-001
```

## Related Documentation

- [Basic Commands Tutorial](basic-commands-tutorial-EN) - Simple tutorial for beginners
- [Agile Tutorial](agile-tutorial-EN) - Agile workflows
- [CLI Reference](cli-reference-EN) - Complete command reference
- [Query System](query-system-EN) - Advanced querying
- [Report Guide](report-guide-EN) - Comprehensive reporting

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31  
**Difficulty:** Intermediate to Advanced



---

[← Back to Home](Home-EN) | [Documentação em Português](Tutorial-Completo-PT)
