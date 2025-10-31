# Frequently Asked Questions (FAQ)

Common questions and answers about TaskTaskRevolution.

> **Related Documentation:**
> - [Getting Started](Home-EN) - Installation and setup
> - [Quick Start](Quick-Start-EN) - Quick start guide
> - [Troubleshooting Guide](./troubleshooting-guide.md) - Common issues and solutions

## General Questions

### What is TaskTaskRevolution?

TaskTaskRevolution is a powerful, feature-rich project management system built with Rust. It provides comprehensive tools for managing companies, projects, tasks, and resources with advanced querying, searching, reporting capabilities, and multi-timezone support for global projects.

### How do I install TaskTaskRevolution?

See the [Installation Guide](Installation-EN) for detailed instructions. Quick install:

```bash
cargo install --path .
# Or
cargo build --release
```

### What version of Rust is required?

TaskTaskRevolution requires Rust 1.70.0 or later.

### How do I get started?

See the [Quick Start Guide](Quick-Start-EN) for a step-by-step tutorial.

## Workspace and Configuration

### How do I initialize a workspace?

```bash
ttr init --name "Your Name" --email "your@email.com" --company "Your Company"
```

Or use the quick start with examples:

```bash
ttr workspace init --with-examples
```

### Where is data stored?

Data is stored in the `.ttr/` directory in your workspace root:
```
.ttr/
├── companies/
│   └── {COMPANY}/
│       ├── projects/
│       ├── resources/
│       └── tasks/
├── dependencies.yaml
└── config.yaml
```

### Can I use multiple workspaces?

Yes, each directory can have its own workspace. Just run `ttr init` in different directories.

### How do I configure timezone settings?

See the [Configuration Guide](Configuration-EN) and [Timezone System Guide](./timezone-system.md).

## Entities (Company, Project, Task, Resource)

### What is a company?

A company is a top-level organizational unit that contains projects, resources, and tasks.

### What is the difference between company-scoped and project-scoped resources?

- **Company-scoped**: Resources available to all projects in the company
- **Project-scoped**: Resources available only to a specific project

See [Resource Management Guide](./resource-management.md) for details.

### How do I create entities?

Use the `create` command (or alias `new`):

```bash
# Create company
ttr create company --name "Tech Corp" --code "TECH-001"

# Create project
ttr create project --name "Web App" --code "WEB-APP" --company "TECH-001"

# Create task
ttr create task --name "Login Feature" --project "WEB-APP" --company "TECH-001"

# Create resource
ttr create resource --name "John Doe" --type "Developer" --company "TECH-001"
```

### What are entity codes?

Entity codes are unique identifiers for entities (e.g., `TECH-001`, `WEB-APP`, `TASK-001`). They are used to reference entities in commands.

### Can I change entity codes?

Entity codes should be set when creating entities and typically shouldn't be changed. If needed, you may need to recreate the entity.

## Task Management

### How do I link tasks?

```bash
ttr link tasks --from TASK-001 --to TASK-002 --project WEB-APP --company TECH-001
```

See [Link and Unlink Guide](./link-unlink-guide.md) for details.

### What are dependency types?

TaskTaskRevolution supports four dependency types:
- **FS** (Finish-to-Start): Task B cannot start until Task A finishes
- **SS** (Start-to-Start): Task B cannot start until Task A starts
- **FF** (Finish-to-Finish): Task B cannot finish until Task A finishes
- **SF** (Start-to-Finish): Task B cannot finish until Task A starts

### How does CPM work?

See the [CPM Guide](./cpm.md) for detailed information about Critical Path Method calculations.

### How do I assign resources to tasks?

```bash
ttr task assign-resource \
  --task TASK-001 \
  --resource DEV-001 \
  --project WEB-APP \
  --company TECH-001
```

## Search and Query

### What's the difference between search and query?

- **Search**: Full-text search across all files with regex and fuzzy matching
- **Query**: Structured querying with filtering, sorting, and aggregation

See [Search System Guide](./search-system.md) and [Query System Guide](./query-system.md).

### How do I search for tasks?

```bash
# Basic search
ttr search "login"

# Search by entity type
ttr search "authentication" --entity-type task
```

### How do I query entities?

```bash
ttr query --entity-type task --query "status=InProgress AND priority>=5"
```

See [Query System Guide](./query-system.md) for syntax details.

## Reports

### How do I generate reports?

```bash
ttr report generate --type task --format json --output tasks.json
```

See [Report Guide](./report-guide.md) for detailed options.

### What report formats are supported?

- JSON
- CSV
- YAML
- PDF

### Can I filter reports?

Yes, use `--filter`, `--project`, `--company`, or `--resource` flags.

## Templates

### What are templates?

Templates allow you to quickly create new projects with predefined structure, tasks, and resources.

### How do I use templates?

```bash
# List templates
ttr template list

# Create project from template
ttr template create --template web-app --name "My App" --code APP-001 --company TECH-001
```

See [Template Guide](./template-guide.md) for details.

### Can I create custom templates?

Yes, place template YAML files in `templates/projects/` directory.

## Agile and WIP

### How do I manage sprints?

```bash
ttr agile sprint create --name "Sprint 1" --project WEB-APP
```

See [Agile Guide](./agile-guide.md) for details.

### What are WIP limits?

Work In Progress (WIP) limits prevent resource overallocation by limiting concurrent tasks.

### How do I set WIP limits?

```bash
ttr wip set --resource DEV-001 --max-tasks 5 --max-projects 3
```

See [WIP Guide](./wip-guide.md) for details.

## Timezone

### How do I handle multiple timezones?

See the [Timezone System Guide](./timezone-system.md) for comprehensive timezone management.

### How do I convert times between timezones?

```bash
ttr timezone convert --from "UTC" --to "America/New_York" --time "2024-01-15 14:00:00"
```

## Validation and Testing

### How do I validate my workspace?

```bash
ttr validate

# With strict mode
ttr validate --strict
```

### What does validation check?

Validation checks:
- Entity integrity
- Data consistency
- File structure
- Configuration validity
- Dependency validity

## CLI Commands

### What are CLI aliases?

CLI aliases provide shorter command names. See [CLI Aliases Guide](./cli-aliases.md):
- `new` = `create`
- `ls` = `list`
- `edit` = `update`
- `rm` = `delete`
- `q` = `query`

### How do I get help for a command?

```bash
ttr --help
ttr create --help
ttr list --help
```

### Can I use shell completions?

Yes! See [Shell Completions Guide](./shell-completions.md) for bash, zsh, fish, and PowerShell.

## Error Messages

### What does "Entity not found" mean?

The entity (company, project, task, resource) with the specified code doesn't exist. Verify the code is correct.

### What does "WIP limits exceeded" mean?

The resource has reached its maximum concurrent task limit. Check WIP status: `ttr wip status --resource DEV-001`

### What does "Circular dependency detected" mean?

You've created a dependency cycle between tasks. Review and remove dependencies to break the cycle.

See [Troubleshooting Guide](./troubleshooting-guide.md) for more error solutions.

## Performance

### Commands are slow. What can I do?

1. Check workspace size: `du -sh .ttr/`
2. Use filters to limit data
3. Check system resources
4. Use pagination for large queries

### How can I optimize performance?

1. Keep workspace size manageable
2. Use indexes for frequent queries
3. Filter data before processing
4. Use appropriate output formats

## Data Management

### Can I backup my workspace?

Yes! The workspace is in the `.ttr/` directory. Simply copy it:

```bash
cp -r .ttr .ttr.backup
```

### Can I use version control?

Yes! You can commit the `.ttr/` directory to git. Be careful with sensitive data in resources.

### How do I migrate data?

See the [Migration Guide](./migration-guide.md) for data migration instructions.

## Advanced Topics

### How does the query engine work?

See the [Query System Guide](./query-system.md) for architecture and usage details.

### How does the search system work?

See the [Search System Guide](./search-system.md) for implementation and usage details.

### What is the API version policy?

See the [API Version Policy Guide](./api-version-policy.md) for versioning strategy.

## Getting Help

### Where can I find more documentation?

- [Documentation Index](Home-EN)
- [Getting Started Guides](Home-EN)
- [Feature Guides](./)
- [Examples](Home-EN)

### How do I report bugs?

1. Check existing issues on GitHub
2. Include error messages and steps to reproduce
3. Include workspace structure and configuration (remove sensitive data)

### Can I contribute?

Yes! See [Contributing Guide](Home-EN) for details.

---

**See Also:**
- [Getting Started](Home-EN) - Installation and setup
- [Quick Start](Quick-Start-EN) - Quick start tutorial
- [Troubleshooting Guide](./troubleshooting-guide.md) - Common issues

