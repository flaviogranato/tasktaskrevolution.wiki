# Basic Commands Tutorial

A simple, step-by-step guide to get started with TaskTaskRevolution's most common commands.

## Overview

This tutorial covers the essential commands you'll use daily:
- Creating entities (companies, projects, tasks, resources)
- Listing what you have
- Updating entities
- Deleting entities

## Prerequisites

- TaskTaskRevolution installed (`ttr` command available)
- Basic understanding of terminal/command line

## Step 1: Initialize Your Workspace

Before creating anything, you need to initialize your workspace:

```bash
ttr init \
  --name "Your Name" \
  --email "your.email@example.com" \
  --company-name "My Company"
```

This creates the basic structure for your project management system.

### Alternative: Quick Start with Examples

For a faster start with sample data to explore:

```bash
ttr workspace init --with-examples
```

This creates:
- Sample companies, projects, tasks, and resources
- Example workflows you can learn from
- A fully configured workspace ready to use
```

## Step 2: Create Your First Company

Companies are the top-level organizational unit:

```bash
ttr create company \
  --name "Tech Corp" \
  --code "TECH-001" \
  --description "Our technology company"
```

**Output:**
```
✅ Company created successfully: TECH-001
```

## Step 3: Create a Project

Projects belong to companies and organize work:

```bash
ttr create project \
  --name "Website Redesign" \
  --code "WEB-001" \
  --company "TECH-001" \
  --start-date "2025-02-01" \
  --end-date "2025-06-30" \
  --description "Redesign company website"
```

**Options:**
- `--name`: Project name
- `--code`: Unique project identifier
- `--company`: Company code it belongs to
- `--start-date`: Project start (YYYY-MM-DD)
- `--end-date`: Project end (YYYY-MM-DD)
- `--description`: Optional description

## Step 4: Create a Resource (Team Member)

Resources are people who work on projects:

```bash
ttr create resource \
  --name "John Doe" \
  --code "DEV-001" \
  --type "Developer" \
  --email "john@example.com" \
  --company "TECH-001" \
  --description "Senior Full-Stack Developer"
```

**Options:**
- `--name`: Person's name
- `--code`: Unique identifier (e.g., DEV-001, DSG-001)
- `--type`: Role type (Developer, Designer, Manager, etc.)
- `--email`: Email address
- `--company`: Company they belong to

## Step 5: Create Tasks

Tasks are the actual work items within projects:

```bash
ttr create task \
  --name "Design Homepage" \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001" \
  --start-date "2025-02-01" \
  --due-date "2025-02-15" \
  --description "Design new homepage layout" \
  --assigned-resources "DEV-001"
```

**Options:**
- `--name`: Task name
- `--code`: Unique task identifier
- `--project`: Project code
- `--company`: Company code
- `--start-date`: When task starts
- `--due-date`: When task is due
- `--assigned-resources`: Comma-separated resource codes (e.g., "DEV-001,DSG-001")

## Step 6: View Entity Details

### Describe a Task

View detailed information about a task:

```bash
ttr task describe \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001"
```

This shows:
- Task details and status
- Assigned resources
- Dates and dependencies
- Related information

### Describe a Project

View detailed information about a project:

```bash
ttr project describe \
  --code "WEB-001" \
  --company "TECH-001"
```

### Describe a Resource

View detailed information about a resource:

```bash
ttr resource describe --code "DEV-001"
```

## Step 7: List Your Entities

### List All Companies

```bash
ttr list companies
```

### List Projects

```bash
# All projects
ttr list projects

# Projects in a specific company
ttr list projects --company TECH-001
```

### List Tasks

```bash
# All tasks
ttr list tasks

# Tasks in a project
ttr list tasks --project WEB-001

# Tasks in a company
ttr list tasks --company TECH-001
```

### List Resources

```bash
# All resources
ttr list resources

# Resources in a company
ttr list resources --company TECH-001
```

## Step 8: Update Entities

### Update a Project

```bash
ttr update project \
  --code "WEB-001" \
  --company "TECH-001" \
  --name "Website Redesign v2" \
  --end-date "2025-07-31"
```

You only need to specify the fields you want to change.

### Update a Task

```bash
ttr update task \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001" \
  --due-date "2025-02-20" \
  --description "Updated description"
```

### Update a Resource

```bash
ttr update resource \
  --code "DEV-001" \
  --company "TECH-001" \
  --email "john.doe@example.com"
```

## Step 9: Validate Your Data

Before making important changes, validate your data:

```bash
# Validate all entities
ttr validate

# Validate with strict mode (more checks)
ttr validate --strict

# Validate specific entity type
ttr validate --entity-type project
```

Validation checks:
- Data integrity
- Reference consistency (companies, projects, tasks)
- Required fields
- Date ranges
- Business rules

## Step 10: Delete Entities

**⚠️ Warning:** Deletion is permanent!

### Delete a Task

```bash
ttr delete task \
  --code "TASK-001" \
  --project "WEB-001" \
  --company "TECH-001"
```

### Delete a Project

```bash
ttr delete project \
  --code "WEB-001" \
  --company "TECH-001"
```

### Delete a Resource

```bash
ttr delete resource \
  --code "DEV-001" \
  --company "TECH-001"
```

## Common Workflow Example

Here's a complete example workflow:

```bash
# 1. Initialize workspace
ttr init --name "Alice" --email "alice@example.com"

# 2. Create company
ttr create company --name "Acme Inc" --code "ACME"

# 3. Create project
ttr create project \
  --name "Mobile App" \
  --code "MOBILE-APP" \
  --company "ACME" \
  --start-date "2025-02-01" \
  --end-date "2025-08-31"

# 4. Create team members
ttr create resource \
  --name "Bob" --code "DEV-001" --type "Developer" \
  --email "bob@example.com" --company "ACME"

ttr create resource \
  --name "Carol" --code "DSG-001" --type "Designer" \
  --email "carol@example.com" --company "ACME"

# 5. Create tasks
ttr create task \
  --name "UI Design" --code "TASK-001" \
  --project "MOBILE-APP" --company "ACME" \
  --start-date "2025-02-01" --due-date "2025-02-28" \
  --assigned-resources "DSG-001"

ttr create task \
  --name "Backend API" --code "TASK-002" \
  --project "MOBILE-APP" --company "ACME" \
  --start-date "2025-03-01" --due-date "2025-03-31" \
  --assigned-resources "DEV-001"

# 6. List everything
ttr list projects --company ACME
ttr list tasks --project MOBILE-APP
ttr list resources --company ACME

# 7. Update task status
ttr update task \
  --code "TASK-001" --project "MOBILE-APP" --company "ACME" \
  --due-date "2025-03-05"
```

## Quick Reference

### Create Commands

```bash
# Company
ttr create company --name "Name" --code "CODE"

# Project
ttr create project --name "Name" --code "CODE" \
  --company "COMPANY" --start-date "YYYY-MM-DD" --end-date "YYYY-MM-DD"

# Task
ttr create task --name "Name" --code "CODE" \
  --project "PROJECT" --company "COMPANY" \
  --start-date "YYYY-MM-DD" --due-date "YYYY-MM-DD"

# Resource
ttr create resource --name "Name" --code "CODE" \
  --type "Type" --email "email@example.com" --company "COMPANY"
```

### List Commands

```bash
ttr list companies
ttr list projects [--company CODE]
ttr list tasks [--project CODE] [--company CODE]
ttr list resources [--company CODE]
```

### Update Commands

```bash
ttr update project --code "CODE" [--company "COMPANY"] [--name "NEW"] [--end-date "DATE"]
ttr update task --code "CODE" [--project "PROJECT"] [--company "COMPANY"] [--due-date "DATE"]
ttr update resource --code "CODE" [--company "COMPANY"] [--email "EMAIL"]
```

### Delete Commands

```bash
ttr delete project --code "CODE" [--company "COMPANY"]
ttr delete task --code "CODE" [--project "PROJECT"] [--company "COMPANY"]
ttr delete resource --code "CODE" [--company "COMPANY"]
```

## Tips

1. **Use consistent codes**: Use patterns like `PROJ-001`, `TASK-001`, `DEV-001`
2. **Dates format**: Always use `YYYY-MM-DD` (e.g., `2025-02-15`)
3. **Company context**: If you're in a company directory, `--company` becomes optional
4. **Auto-generated codes**: If you omit `--code`, TTR will auto-generate one
5. **Multiple resources**: Separate codes with commas: `"DEV-001,DSG-001"`

## Next Steps

Now that you know the basics:
- Learn about [templates](../template-guide.md) to quickly create projects
- Explore [linking tasks](../link-unlink-guide.md) to create dependencies
- Check out [querying](../query-system.md) to filter and find entities
- Read the [complete tutorial](complete-tutorial-EN) for advanced features

## Related Documentation

- [Quick Start Guide](../getting-started/quick-start.md)
- [Complete Tutorial](complete-tutorial-EN)
- [Agile Tutorial](agile-tutorial-EN)
- [CLI Reference](cli-reference-EN)

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31  
**Difficulty:** Beginner



---

[← Back to Home](Home-EN) | [Documentação em Português](Tutorial-Comandos-Basicos-PT)
