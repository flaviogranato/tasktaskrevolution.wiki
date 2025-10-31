# CLI Commands Reference

Complete reference for all TaskTaskRevolution CLI commands.

> **Related Documentation:**
> - [CLI Aliases Guide](#cli-aliases.md) - Command shortcuts
> - [Shell Completions Guide](#shell-completions.md) - Auto-completion setup
> - [Getting Started Guides](Home-EN) - Installation and setup

## Command Structure

TaskTaskRevolution commands follow this structure:

```bash
ttr <command> [subcommand] [options] [arguments]
```

## Global Options

All commands support these global options:

- `--verbose` / `-v`: Enable verbose output
- `--quiet` / `-q`: Suppress output
- `--debug`: Enable debug mode
- `--json-logs`: Output logs in JSON format
- `--help` / `-h`: Show command help

## Workspace Commands

### Initialize Workspace

```bash
ttr init \
  --name "Your Name" \
  --email "your@email.com" \
  --company "Your Company" \
  [--timezone "UTC"] \
  [--work-hours-start "09:00"] \
  [--work-hours-end "18:00"] \
  [--work-days "monday,tuesday,wednesday,thursday,friday"]
```

**Alias:** None  
**Description:** Initialize a new workspace with configuration.

**Options:**
- `--name` / `-n`: Manager name (required)
- `--email` / `-e`: Manager email (required)
- `--company`: Company name (default: "Default Company")
- `--timezone` / `-t`: Default timezone (default: "UTC")
- `--work-hours-start`: Work hours start (default: "09:00")
- `--work-hours-end`: Work hours end (default: "18:00")
- `--work-days`: Work days (default: "monday,tuesday,wednesday,thursday,friday")

### Workspace with Examples

```bash
ttr workspace init [--with-examples] \
  [--name "Project Manager"] \
  [--email "manager@example.com"] \
  [--company-name "Tech Corp"] \
  [--company-code "TECH-001"] \
  [--timezone "UTC"] \
  [--yes]
```

**Description:** Initialize workspace with example data for quick start.

**Options:**
- `--with-examples`: Include example companies, projects, and tasks
- `--yes`: Skip interactive prompts

## Entity Management Commands

### Create Entities

```bash
ttr create <entity> [options]
# Alias: ttr new <entity> [options]
```

#### Create Company

```bash
ttr create company \
  --name "Tech Corp" \
  --code "TECH-001" \
  [--description "Description"]
```

**Options:**
- `--name` / `-n`: Company name (required)
- `--code` / `-c`: Company code (required)
- `--description` / `-d`: Company description

#### Create Project

```bash
ttr create project \
  --name "Web Application" \
  --code "WEB-APP" \
  --start-date "2024-01-01" \
  --end-date "2024-12-31" \
  [--company "TECH-001"] \
  [--description "Description"] \
  [--template "template-name"] \
  [--template-vars "key1=value1,key2=value2"] \
  [--budget 50000.0] \
  [--currency "USD"]
```

**Options:**
- `--name` / `-n`: Project name (required)
- `--code`: Project code (auto-generated if not provided)
- `--company`: Company code
- `--start-date`: Start date YYYY-MM-DD (required)
- `--end-date`: End date YYYY-MM-DD (required)
- `--description` / `-d`: Project description
- `--template`: Template name
- `--template-vars`: Template variables (key=value pairs)
- `--budget`: Initial budget amount
- `--currency`: Budget currency (default: "USD")

#### Create Task

```bash
ttr create task \
  --name "Implement Login" \
  --start-date "2024-01-01" \
  --due-date "2024-01-15" \
  [--code "TASK-001"] \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--description "Description"] \
  [--assigned-resources "DEV-001,DEV-002"]
```

**Options:**
- `--name` / `-n`: Task name (required)
- `--code`: Task code (auto-generated if not provided)
- `--project` / `-p`: Project code
- `--company`: Company code
- `--start-date`: Start date YYYY-MM-DD (required)
- `--due-date`: Due date YYYY-MM-DD (required)
- `--description` / `-d`: Task description
- `--assigned-resources`: Comma-separated resource codes

#### Create Resource

```bash
ttr create resource \
  --name "John Doe" \
  --type "Developer" \
  --email "john@example.com" \
  [--code "DEV-001"] \
  [--company "TECH-001"] \
  [--description "Description"] \
  [--start-date "2024-01-01"] \
  [--end-date "2024-12-31"]
```

**Options:**
- `--name` / `-n`: Resource name (required)
- `--type` / `-t`: Resource type (required)
- `--email` / `-e`: Resource email (required)
- `--code`: Resource code (auto-generated if not provided)
- `--company`: Company code
- `--description` / `-d`: Resource description
- `--start-date`: Start date YYYY-MM-DD
- `--end-date`: End date YYYY-MM-DD

### List Entities

```bash
ttr list <entity> [options]
# Alias: ttr ls <entity> [options]
```

#### List Companies

```bash
ttr list companies
```

#### List Projects

```bash
ttr list projects [--company "TECH-001"]
```

**Options:**
- `--company` / `-c`: Filter by company code

#### List Tasks

```bash
ttr list tasks [--project "WEB-APP"] [--company "TECH-001"]
```

**Options:**
- `--project` / `-p`: Filter by project code
- `--company` / `-c`: Filter by company code

#### List Resources

```bash
ttr list resources [--company "TECH-001"]
```

**Options:**
- `--company` / `-c`: Filter by company code

### Update Entities

```bash
ttr update <entity> [options]
# Alias: ttr edit <entity> [options]
```

#### Update Project

```bash
ttr update project \
  --code "WEB-APP" \
  [--company "TECH-001"] \
  [--name "New Name"] \
  [--description "New Description"] \
  [--start-date "2024-02-01"] \
  [--end-date "2024-12-31"]
```

#### Update Task

```bash
ttr update task \
  --code "TASK-001" \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--name "New Name"] \
  [--description "New Description"] \
  [--start-date "2024-02-01"] \
  [--due-date "2024-02-15"]
```

#### Update Resource

```bash
ttr update resource \
  --code "DEV-001" \
  [--company "TECH-001"] \
  [--name "New Name"] \
  [--type "New Type"] \
  [--email "new@email.com"] \
  [--description "New Description"]
```

### Delete Entities

```bash
ttr delete <entity> [options]
# Alias: ttr rm <entity> [options]
```

**Note:** Entities are soft-deleted (marked as cancelled) rather than physically removed.

#### Delete Project

```bash
ttr delete project --code "WEB-APP" [--company "TECH-001"]
```

#### Delete Task

```bash
ttr delete task --code "TASK-001" [--project "WEB-APP"] [--company "TECH-001"]
```

#### Delete Resource

```bash
ttr delete resource --code "DEV-001" [--company "TECH-001"]
```

### Describe Entities

#### Describe Company

```bash
ttr company describe --code "TECH-001"
```

#### Describe Project

```bash
ttr project describe --code "WEB-APP" --company "TECH-001"
```

#### Describe Task

```bash
ttr task describe --code "TASK-001" --project "WEB-APP" --company "TECH-001"
```

#### Describe Resource

```bash
ttr resource describe --code "DEV-001"
```

## Task Management Commands

### Task-Specific Operations

```bash
ttr task <subcommand> [options]
```

#### Create Task

```bash
ttr task create \
  --name "Task Name" \
  --code "TASK-001" \
  --project "WEB-APP" \
  --company "TECH-001" \
  --start-date "2024-01-01" \
  --due-date "2024-01-15" \
  [--description "Description"] \
  [--assigned-resources "DEV-001,DEV-002"]
```

#### Assign Resource to Task

```bash
ttr task assign-resource \
  --task "TASK-001" \
  --resource "DEV-001" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Link Tasks

```bash
ttr task link \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Unlink Tasks

```bash
ttr task unlink \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

#### Task Dependencies

```bash
# Add dependency
ttr task dependency add \
  --predecessor "TASK-1" \
  --successor "TASK-2" \
  --dependency-type FS \
  [--lag-days 2] \
  [--lead-days 1] \
  [--description "Description"]

# List dependencies
ttr task dependency list [--task "TASK-1"] [--project "PROJ-1"]

# Remove dependency
ttr task dependency remove \
  --predecessor "TASK-1" \
  --successor "TASK-2"

# Dependency summary with CPM
ttr task dependency summary \
  [--cpm] \
  [--project "PROJ-1"] \
  [--format json] \
  [--no-earlier-than TASK-1=2025-01-10] \
  [--no-later-than TASK-5=2025-02-01]

# Validate dependencies
ttr task dependency validate [--project "PROJ-1"]
```

**Dependency Types:** FS, SS, FF, SF  
**Output Formats:** table, json

## Resource Management Commands

### Resource-Specific Operations

```bash
ttr resource <subcommand> [options]
```

#### Create Resource

```bash
ttr resource create \
  --name "John Doe" \
  --type "Developer" \
  --code "DEV-001" \
  --email "john@example.com" \
  [--description "Description"]
```

#### Create Time Off

```bash
ttr resource time-off \
  --resource "DEV-001" \
  --start-date "2024-12-25" \
  --end-date "2024-12-31" \
  --hours 40 \
  [--description "Holiday vacation"]
```

#### Create Vacation

```bash
ttr resource vacation \
  --resource "DEV-001" \
  --start-date "2024-12-25" \
  --end-date "2024-12-31" \
  [--description "Holiday vacation"] \
  [--with-compensation]
```

#### Deactivate Resource

```bash
ttr resource deactivate --code "DEV-001"
```

## Link and Unlink Commands

### Link Tasks

```bash
ttr link tasks \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

### Unlink Tasks

```bash
ttr unlink tasks \
  --from "TASK-001" \
  --to "TASK-002" \
  --project "WEB-APP" \
  --company "TECH-001"
```

## Query and Search Commands

### Query Entities

```bash
ttr query \
  --query "status = 'active' AND priority >= 5" \
  --entity-type project \
  [--format table|json]
# Alias: ttr q
```

**Options:**
- `--query`: Query string (required)
- `--entity-type`: Entity type (project, task, resource, company) (default: "project")
- `--format`: Output format (default: "table")

**See:** [Query System Guide](#query-system.md)

### Search

```bash
ttr search "search term" \
  [--entity-type project|task|resource|company] \
  [--format table|json|csv|list|compact|grouped|highlighted] \
  [--case-sensitive] \
  [--whole-word] \
  [--regex] \
  [--metadata-only] \
  [--content-only] \
  [--max-results 100] \
  [--context-lines 2] \
  [--file-type task] \
  [--min-score 0.5] \
  [--max-score 1.0] \
  [--min-matches 1] \
  [--max-matches 10] \
  [--include-path "**/*.yaml"] \
  [--exclude-path "**/node_modules/**"] \
  [--stats] \
  [--workspace "."]
# Alias: ttr s
```

**Options:**
- Query string (required)
- `--entity-type`: Filter by entity type
- `--format`: Output format (default: "table")
- `--case-sensitive`: Case-sensitive search
- `--whole-word`: Whole word matching
- `--regex`: Use regex pattern
- `--metadata-only`: Search only in YAML metadata
- `--content-only`: Search only in content
- `--max-results`: Maximum number of results
- `--context-lines`: Context lines to show (default: 2)
- `--file-type`: Filter by file type
- `--min-score` / `--max-score`: Score thresholds
- `--min-matches` / `--max-matches`: Match count thresholds
- `--include-path` / `--exclude-path`: Path patterns
- `--stats`: Show search statistics
- `--workspace`: Workspace path (default: current directory)

**See:** [Search System Guide](#search-system.md)

## Report Commands

### Generate Reports

```bash
ttr report generate \
  --type task|project|resource|company \
  --format json|csv|yaml|pdf \
  [--output "report.json"] \
  [--filter "field:value"] \
  [--group-by "field"] \
  [--sort-by "field"] \
  [--sort-order ascending|descending] \
  [--summary] \
  [--template "template-name"] \
  [--project "WEB-APP"] \
  [--company "TECH-001"] \
  [--resource "DEV-001"]
```

**Options:**
- `--type` / `-t`: Report type (required)
- `--format` / `-f`: Output format (default: "json")
- `--output` / `-o`: Output file path
- `--filter`: Filter by field:value (can specify multiple)
- `--group-by`: Group results by field
- `--sort-by`: Sort by field
- `--sort-order`: Sort order (default: "ascending")
- `--summary`: Include summary statistics
- `--template`: Template name
- `--project`: Filter by project code
- `--company`: Filter by company code
- `--resource`: Filter by resource code

**See:** [Report Guide](#report-guide.md)

## Template Commands

### Template Operations

```bash
ttr template <subcommand> [options]
# Alias: ttr tmpl
```

#### List Templates

```bash
ttr template list
```

#### Show Template

```bash
ttr template show --name "web-app"
```

#### Create from Template

```bash
ttr template create \
  --template "web-app" \
  --name "My Web App" \
  --code "WEB-APP-001" \
  --company "TECH-001" \
  [--params "key1=value1,key2=value2"]
```

**See:** [Template Guide](#template-guide.md)

## Schedule Commands

### Schedule Management

```bash
ttr schedule <subcommand> [options]
```

#### Create Schedule

```bash
ttr schedule create \
  --project "PROJ-1" \
  [--start-date "2024-01-01"] \
  [--company "COMP-1"]
```

#### Auto Schedule (CPM)

```bash
ttr schedule auto \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--format table|json]
```

#### Critical Path

```bash
ttr schedule critical-path \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--format table|json]
```

#### Resource Leveling

```bash
ttr schedule level-resources \
  --project "PROJ-1" \
  [--company "COMP-1"] \
  [--max-parallel 1] \
  [--prefer-shortest] \
  [--prefer-low-successors] \
  [--max-shift-per-task 5] \
  [--format table|json]
```

**Options:**
- `--project`: Project code (required)
- `--company`: Company code
- `--format`: Output format (default: "table")
- `--max-parallel`: Maximum parallel tasks
- `--prefer-shortest`: Prefer shortest tasks when leveling
- `--prefer-low-successors`: Prefer tasks with fewer successors
- `--max-shift-per-task`: Maximum days to shift per task

**See:** [CPM Guide](#cpm.md)

## Cost and Budget Commands

### Cost Management

```bash
ttr cost <subcommand> [options]
```

#### Add Cost

```bash
ttr cost add \
  --resource "RES-1" \
  --amount 100.0 \
  --cost-type hourly|fixed|material|travel \
  --project "PROJ-1" \
  [--task "TASK-1"] \
  [--description "Description"]
```

#### Calculate Costs

```bash
ttr cost calculate --project "PROJ-1"
```

#### Cost Report

```bash
ttr cost report \
  --project "PROJ-1" \
  [--format table|json|csv]
```

#### Budget Management

```bash
# Set budget
ttr cost budget set \
  --project "PROJ-1" \
  --amount 50000.0 \
  [--currency "USD"]

# Show budget status
ttr cost budget status --project "PROJ-1"

# Update budget
ttr cost budget update \
  --project "PROJ-1" \
  --amount 60000.0
```

### Budget Commands

```bash
ttr budget <subcommand> [options]
```

#### Create Budget

```bash
ttr budget create \
  --project "PROJ-1" \
  --amount 50000.0 \
  [--company "COMP-1"] \
  [--currency "USD"] \
  [--created-by "system"]
```

#### Show Budget

```bash
ttr budget show \
  --project "PROJ-1" \
  [--company "COMP-1"]
```

#### Update Budget

```bash
ttr budget update \
  --project "PROJ-1" \
  --amount 60000.0 \
  [--company "COMP-1"]
```

## Timezone Commands

### Timezone Management

```bash
ttr timezone <subcommand> [options]
```

#### Set Timezone

```bash
ttr timezone set \
  --timezone "America/New_York" \
  [--global] \
  [--project "PROJ-1"]
```

#### Convert Time

```bash
ttr timezone convert \
  --from "UTC" \
  --to "America/New_York" \
  --time "2024-01-15 14:00:00" \
  [--multiple]
```

#### List Timezones

```bash
ttr timezone list \
  [--country "US"] \
  [--region "America"] \
  [--common] \
  [--format table]
```

#### Sync Schedules

```bash
ttr timezone sync \
  --project "Global Project" \
  --timezone "UTC" \
  --start "2024-01-15 09:00:00" \
  --end "2024-01-15 17:00:00" \
  [--add-participant "alice@company.com" --timezone "America/New_York" --required] \
  [--coordinate] \
  [--detect-conflicts] \
  [--resolve-conflicts]
```

#### Timezone Report

```bash
ttr timezone report \
  [--format json|csv] \
  [--output "report.json"] \
  [--metrics performance|collaboration]
```

**See:** [Timezone System Guide](#timezone-system.md)

## Agile Commands

### Agile Management

```bash
ttr agile <subcommand> [options]
```

#### Sprint Management

```bash
# Create sprint
ttr agile sprint create \
  --name "Sprint 1" \
  --project "WEB-APP" \
  --start-date "2024-01-01" \
  --end-date "2024-01-14" \
  [--capacity 80] \
  [--team-members "DEV-001,DEV-002"]

# Start sprint
ttr agile sprint start --sprint-id "SPRINT-001"

# Complete sprint
ttr agile sprint complete --sprint-id "SPRINT-001"

# List sprints
ttr agile sprint list [--project "WEB-APP"] [--status Active]

# Show sprint
ttr agile sprint show --sprint-id "SPRINT-001"

# Add goal
ttr agile sprint add-goal --sprint-id "SPRINT-001" --goal "Complete login"

# Add task
ttr agile sprint add-task --sprint-id "SPRINT-001" --task-id "TASK-001"
```

#### Kanban Management

```bash
# Create board
ttr agile kanban create \
  --name "Development Board" \
  --project "WEB-APP" \
  [--default]

# List boards
ttr agile kanban list [--project "WEB-APP"]

# Show board
ttr agile kanban show --board-id "BOARD-001"

# Move task
ttr agile kanban move-task \
  --board-id "BOARD-001" \
  --task-id "TASK-001" \
  --from "To Do" \
  --to "In Progress"

# Set WIP limit
ttr agile kanban set-wip-limit \
  --board-id "BOARD-001" \
  --column-id "In Progress" \
  --limit 5
```

#### Burndown Charts

```bash
# Generate burndown
ttr agile burndown generate \
  --sprint-id "SPRINT-001" \
  [--format json|csv]

# Sprint health
ttr agile burndown health --sprint-id "SPRINT-001"

# Predict completion
ttr agile burndown predict --sprint-id "SPRINT-001"
```

#### Velocity Tracking

```bash
# Show velocity
ttr agile velocity show --team-id "TEAM-001"

# Velocity report
ttr agile velocity report \
  --team-id "TEAM-001" \
  [--format json|csv]

# Velocity trend
ttr agile velocity trend --team-id "TEAM-001"

# Analyze velocity
ttr agile velocity analyze --team-id "TEAM-001"
```

#### Agile Reports

```bash
# Sprint report
ttr agile report sprint \
  --sprint-id "SPRINT-001" \
  [--format json] \
  [--output "report.json"]

# Velocity report
ttr agile report velocity \
  --team-id "TEAM-001" \
  [--format json] \
  [--output "report.json"]

# Kanban report
ttr agile report kanban \
  --board-id "BOARD-001" \
  [--format json] \
  [--output "report.json"]

# Dashboard
ttr agile report dashboard \
  [--project "WEB-APP"] \
  [--format json] \
  [--output "dashboard.json"]
```

**See:** [Agile Guide](#agile-guide.md)

## WIP Commands

### Work In Progress Management

```bash
ttr wip <subcommand> [options]
```

#### Set WIP Limits

```bash
ttr wip set \
  --resource "DEV-001" \
  [--max-tasks 5] \
  [--max-projects 3] \
  [--max-allocation 80]
```

**Options:**
- `--resource` / `-r`: Resource code (required)
- `--max-tasks` / `-t`: Maximum concurrent tasks (default: 5)
- `--max-projects` / `-p`: Maximum concurrent projects (default: 3)
- `--max-allocation` / `-a`: Maximum allocation percentage (default: 100)

#### WIP Status

```bash
ttr wip status --resource "DEV-001"
```

#### List WIP Status

```bash
ttr wip list \
  [--status "Within Limits|Approaching Limit|Exceeded"] \
  [--enabled-only]
```

#### Disable WIP Limits

```bash
ttr wip disable --resource "DEV-001"
```

**See:** [WIP Guide](#wip-guide.md)

## Validation Commands

### Validate System

```bash
ttr validate <subcommand> [options]
# Alias: ttr check <subcommand> [options]
```

#### Validate Business Rules

```bash
ttr validate business-rules \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validate Data Integrity

```bash
ttr validate data-integrity \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validate Entities

```bash
ttr validate entities \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

#### Validate System

```bash
ttr validate system \
  [--format table|json|csv] \
  [--output "report.json"] \
  [--strict] \
  [--include-warnings] \
  [--verbose]
```

**Options:**
- `--format`: Output format (default: "table")
- `--output`: Output file path
- `--strict`: Fail on validation errors
- `--include-warnings`: Include warnings in output
- `--verbose`: Verbose output

## Build and Serve Commands

### Build Static Site

```bash
ttr build \
  [--output "dist"] \
  [--base-url "https://example.com"]
```

**Options:**
- `--output` / `-o`: Output directory (default: "dist")
- `--base-url`: Base URL for the site (default: "https://example.com")

### Serve HTML Files

```bash
ttr serve \
  [--port 3000] \
  [--host "localhost"] \
  [--directory "dist"] \
  [--live-reload] \
  [--cors] \
  [--debug]
```

**Options:**
- `--port` / `-p`: Port number (default: 3000)
- `--host`: Host to bind to (default: "localhost")
- `--directory` / `-d`: Directory to serve (default: "dist")
- `--live-reload`: Enable live reload
- `--cors`: Enable CORS for development
- `--debug`: Enable debug mode

## Migration Commands

### Migrate Data

```bash
ttr migrate <subcommand> [options]
```

#### Migrate Manifests

```bash
ttr migrate manifests \
  [--dry-run] \
  [--force] \
  [--backup]
```

#### Migrate to ID-based

```bash
ttr migrate to-id-based \
  [--dry-run] \
  [--force] \
  [--backup]
```

#### Migration Status

```bash
ttr migrate status
```

#### Rollback Migration

```bash
ttr migrate rollback [--backup-dir "backup/"]
```

**See:** [Migration Guide](#migration-guide.md)

## Completions Commands

### Shell Completions

```bash
ttr completions \
  [--shell bash|zsh|fish|powershell|elvish] \
  [--install] \
  [--output-dir "~/.local/share/bash-completion/completions"] \
  [--help]
```

**Options:**
- `--shell` / `-s`: Shell type
- `--install`: Install completions to files
- `--output-dir`: Output directory for installed completions
- `--help`: Show installation help

**See:** [Shell Completions Guide](#shell-completions.md)

## Test Commands

### Test Data

```bash
ttr test-data <subcommand> [options]
```

#### Run Data Validation

```bash
ttr test-data run
```

#### Generate Validation Report

```bash
ttr test-data report
```

#### Validate Entity Type

```bash
ttr test-data validate [--entity-type project|task|resource|company]
```

### E2E Testing

```bash
ttr test-e2e <subcommand> [options]
```

## Command Aliases

For convenience, TaskTaskRevolution provides aliases for common commands:

| Alias | Full Command | Description |
|-------|--------------|-------------|
| `new` | `create` | Create new entities |
| `ls` | `list` | List entities |
| `edit` | `update` | Update entities |
| `rm` | `delete` | Delete entities |
| `check` | `validate` | Validate system |
| `q` | `query` | Query entities |
| `s` | `search` | Search files |
| `tmpl` | `template` | Template management |

**See:** [CLI Aliases Guide](#cli-aliases.md)

## Common Options

Many commands share common options:

### Output Formats

- `--format table|json|csv|yaml|pdf`: Specify output format
- `--output` / `-o`: Output file path

### Filtering

- `--project` / `-p`: Filter by project code
- `--company` / `-c`: Filter by company code
- `--resource` / `-r`: Filter by resource code

### Context Options

- `--workspace`: Workspace path (default: current directory)
- `--yes`: Skip interactive prompts

## Getting Help

### General Help

```bash
ttr --help
ttr <command> --help
ttr <command> <subcommand> --help
```

### Command-Specific Help

```bash
ttr create --help
ttr list --help
ttr validate --help
```

## Examples

### Complete Workflow

```bash
# Initialize workspace
ttr init --name "John Doe" --email "john@example.com" --company "Tech Corp"

# Create company
ttr create company --name "Tech Corp" --code "TECH-001"

# Create project
ttr create project --name "Web App" --code "WEB-APP" --company "TECH-001" \
  --start-date "2024-01-01" --end-date "2024-12-31"

# Create resource
ttr create resource --name "Developer" --type "Developer" --code "DEV-001" \
  --email "dev@example.com" --company "TECH-001"

# Create task
ttr create task --name "Login Feature" --code "TASK-001" --project "WEB-APP" \
  --company "TECH-001" --start-date "2024-01-01" --due-date "2024-01-15"

# Assign resource
ttr task assign-resource --task "TASK-001" --resource "DEV-001" \
  --project "WEB-APP" --company "TECH-001"

# Link tasks
ttr link tasks --from "TASK-001" --to "TASK-002" --project "WEB-APP" \
  --company "TECH-001"

# Generate report
ttr report generate --type task --format json --output tasks.json

# Validate
ttr validate system
```

---

**See Also:**
- [CLI Aliases Guide](#cli-aliases.md) - Command shortcuts
- [Shell Completions Guide](#shell-completions.md) - Auto-completion
- [Getting Started Guides](Home-EN) - Installation and setup
- [FAQ](#faq.md) - Frequently asked questions

