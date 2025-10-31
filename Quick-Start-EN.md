# Quick Start Guide

Get up and running with TaskTaskRevolution in minutes!

## Prerequisites

- TaskTaskRevolution installed (see [Installation Guide](./installation.md))
- Basic familiarity with command-line interfaces

## Step 1: Initialize Your Workspace

Start by initializing your workspace:

```bash
ttr init --name "Your Name" --email "your@email.com" --company "Your Company"
```

Or use the quick start with examples:

```bash
ttr workspace init --with-examples
```

This creates:
- `config.yaml` - Workspace configuration
- `.ttr/` directory - Internal data storage
- Example companies, projects, and tasks (if using `--with-examples`)

## Step 2: Create Your First Company

```bash
ttr create company --name "Tech Corp" --code "TECH-001"
```

## Step 3: Create Your First Project

```bash
ttr create project \
  --name "Web Application" \
  --company TECH-001 \
  --start-date 2024-01-01 \
  --end-date 2024-12-31
```

## Step 4: Create Your First Task

```bash
ttr create task \
  --name "Implement Login" \
  --project WEB-APP \
  --company TECH-001 \
  --start-date 2024-01-01 \
  --due-date 2024-01-15
```

## Step 5: Create a Resource

```bash
ttr create resource \
  --name "John Doe" \
  --type "Developer" \
  --email "john@example.com" \
  --company TECH-001
```

## Step 6: Assign Resource to Task

```bash
ttr task assign-resource --task TASK-001 --resource DEV-001
```

## Step 7: List Your Entities

```bash
# List companies
ttr list companies

# List projects
ttr list projects --company TECH-001

# List tasks
ttr list tasks --project WEB-APP --company TECH-001

# List resources
ttr list resources --company TECH-001
```

## Step 8: View Details

```bash
# Describe a company
ttr company describe --code TECH-001

# Describe a project
ttr project describe --code WEB-APP

# Describe a task
ttr task describe --code TASK-001 --project WEB-APP --company TECH-001
```

## Step 9: Build Your First Report

Generate HTML reports:

```bash
ttr build --output dist --base-url "http://localhost:3000"
```

Serve locally:

```bash
ttr serve --port 3000 --directory dist
```

Visit `http://localhost:3000` in your browser!

## Common Next Steps

### Link Tasks with Dependencies

```bash
ttr task link --from TASK-001 --to TASK-002 --type "depends_on"
```

### Search Your Workspace

```bash
# Basic search
ttr search "login"

# Search by entity type
ttr search "active" --entity-type project
```

### Query Entities

```bash
# Query active projects
ttr query --query "status = 'active'" --entity-type project
```

### Calculate Critical Path

```bash
ttr task dependency summary --cpm
```

## Getting Help

```bash
# General help
ttr --help

# Command-specific help
ttr create --help
ttr list --help
```

## What's Next?

- Read the [Configuration Guide](./configuration.md) for advanced setup
- Explore [User Guides](#) for detailed feature documentation
- Check [CLI Reference](#cli-reference.md) for all commands
- Join the community for support and updates

---

**Happy project managing! 🚀**

