# Template Guide

This guide explains how to use project templates in TaskTaskRevolution to quickly create new projects with predefined structure, tasks, and resources.

> **Related Documentation:**
> - [Project Management](./project-management.md) - Managing projects
> - [Task Management](./task-management.md) - Managing tasks
> - [Resource Management](./resource-management.md) - Managing resources

## Overview

Templates in TaskTaskRevolution allow you to create standardized project structures with:
- Predefined project configurations
- Task hierarchies and dependencies
- Resource assignments
- Phase definitions
- Customizable variables

Templates are stored in `templates/projects/` directory as YAML files and can be used to quickly bootstrap new projects with consistent structure.

## Basic Usage

### List Available Templates

View all available templates:

```bash
# List all templates
ttr template list
```

**Output:**
```
Available templates:
  - web-app: Web application project template
  - api-project: REST API development template
  - mobile-app: Mobile application template
```

### Show Template Details

View detailed information about a specific template:

```bash
# Show template details including variables
ttr template show --name web-app
```

**Output:**
```
Template: web-app
Description: Web application project template
Version: 1.0.0
Category: web-development
Tags: ["web", "frontend", "backend"]
Variables:
  - project_name: Project display name (string)
  - team_size: Number of team members (number)
  - database_type: Database technology (string)
```

### Create Project from Template

Create a new project using a template:

```bash
# Create project from template
ttr template create \
  --template web-app \
  --name "My Web Application" \
  --code WEB-APP-001 \
  --company TECH-001
```

### Using Template Variables

Pass custom parameters to templates:

```bash
# Create project with template variables
ttr template create \
  --template web-app \
  --name "E-commerce Platform" \
  --code ECOM-001 \
  --company TECH-001 \
  --params team_size=5,database_type=postgresql,framework=react
```

## Template Structure

Templates are YAML files with the following structure:

```yaml
metadata:
  name: "web-app"
  description: "Web application project template"
  version: "1.0.0"
  tags:
    - "web"
    - "frontend"
    - "backend"
  category: "web-development"

spec:
  project:
    name: "{{project_name}}"
    description: "{{project_description}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
    timezone: "UTC"
  
  resources:
    - name: "{{team_lead_name}}"
      type: "Tech Lead"
      skills:
        - "leadership"
        - "architecture"
      capacity: 8
    - name: "Developer"
      type: "Developer"
      skills:
        - "programming"
      capacity: 8
  
  tasks:
    - name: "Setup Project"
      description: "Initialize project structure"
      priority: "High"
      category: "setup"
      estimated_hours: 16
      dependencies: []
    - name: "Implement Feature"
      description: "Develop core feature"
      priority: "Medium"
      category: "development"
      estimated_hours: 40
      dependencies:
        - "Setup Project"
  
  phases:
    - name: "Phase 1: Setup"
      duration: 2  # weeks
      tasks:
        - "Setup Project"
    - name: "Phase 2: Development"
      duration: 4  # weeks
      tasks:
        - "Implement Feature"
  
  variables:
    project_name:
      type: "string"
      required: true
      description: "Project display name"
      example: "My Web Application"
    team_size:
      type: "number"
      required: false
      description: "Number of team members"
      example: "5"
      default: "3"
    database_type:
      type: "string"
      required: false
      description: "Database technology"
      example: "postgresql"
      default: "sqlite"
```

## Template Variables

### Variable Types

Templates support different variable types:

- **string**: Text values
- **number**: Numeric values
- **boolean**: True/false values
- **date**: Date values

### Variable Properties

Each variable can have:
- `type`: Variable type (string, number, boolean, date)
- `required`: Whether the variable must be provided
- `description`: What the variable is used for
- `example`: Example value
- `default`: Default value if not provided

### Using Variables in Templates

Variables are referenced using `{{variable_name}}` syntax:

```yaml
spec:
  project:
    name: "{{project_name}}"  # Will be replaced with actual value
    description: "{{project_description}}"
```

### Providing Variable Values

Pass variables using `--params`:

```bash
# Single variable
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params team_size=5

# Multiple variables
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params team_size=5,database_type=postgresql,framework=react

# Variables with spaces (use quotes in shell)
ttr template create \
  --template web-app \
  --name "My App" \
  --code APP-001 \
  --company COMP-001 \
  --params "project_description=My awesome web application"
```

## Template Categories

### Web Development Templates

Templates for web applications:
- `web-app`: Full-stack web application
- `api-project`: REST API development
- `frontend-only`: Frontend-only project
- `backend-only`: Backend-only project

### Mobile Development Templates

Templates for mobile applications:
- `mobile-app`: Mobile application template
- `ios-app`: iOS-specific template
- `android-app`: Android-specific template

### Data Science Templates

Templates for data science projects:
- `ml-project`: Machine learning project
- `data-analysis`: Data analysis project

## Creating Custom Templates

### Template Location

Place template files in `templates/projects/` directory:

```
templates/
  projects/
    web-app.yaml
    api-project.yaml
    custom-template.yaml
```

### Template Naming

- Use lowercase names with hyphens
- Descriptive names that indicate purpose
- Match filename with metadata name

### Template Example

Create a simple custom template:

```yaml
# templates/projects/my-template.yaml
metadata:
  name: "my-template"
  description: "My custom project template"
  version: "1.0.0"
  tags: ["custom", "example"]
  category: "custom"

spec:
  project:
    name: "{{project_name}}"
    description: "{{project_description}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
    timezone: "UTC"
  
  tasks:
    - name: "Initial Task"
      description: "First task in project"
      priority: "High"
      category: "setup"
      estimated_hours: 8
      dependencies: []
  
  variables:
    project_name:
      type: "string"
      required: true
      description: "Name of the project"
      example: "My Project"
    project_description:
      type: "string"
      required: false
      description: "Project description"
      example: "A description of my project"
      default: "No description provided"
```

## Advanced Usage

### Template Inheritance

While not directly supported, you can:
1. Create base templates with common structure
2. Create specialized templates that reference base templates
3. Copy and modify existing templates

### Template Validation

Templates are automatically validated when:
- Listing templates
- Showing template details
- Creating from template

Validation checks:
- Required fields present
- Variable references valid
- Task dependencies exist
- Resource types valid

### Template Versioning

Templates include version information:
- Use semantic versioning (major.minor.patch)
- Update version when making breaking changes
- Document changes in template description

## Best Practices

1. **Use Descriptive Names**: Template names should clearly indicate purpose
2. **Document Variables**: Provide clear descriptions and examples
3. **Set Defaults**: Provide default values for optional variables
4. **Test Templates**: Test templates before using in production
5. **Version Control**: Track template changes in version control
6. **Reuse Common Structures**: Create base templates for common patterns

## Troubleshooting

### Common Issues

**"Template not found" error:**
- Verify template exists in `templates/projects/` directory
- Check template name matches filename (without .yaml extension)
- Ensure template file is valid YAML

**"Variable not provided" error:**
- Check required variables are provided
- Verify variable names match template definition
- Use `--params` to provide values

**"Template validation failed" error:**
- Check YAML syntax is valid
- Verify required fields are present
- Ensure variable references are correct
- Check task dependencies reference existing tasks

**"Project creation failed" error:**
- Verify company code exists
- Check project code is unique
- Ensure template variables are correctly formatted
- Check file permissions

## Examples

### Creating a Web Application Project

```bash
# List available templates
ttr template list

# View template details
ttr template show --name web-app

# Create project with all variables
ttr template create \
  --template web-app \
  --name "E-commerce Platform" \
  --code ECOM-001 \
  --company TECH-001 \
  --params team_size=6,database_type=postgresql,framework=nextjs

# Verify project created
ttr list projects --company TECH-001
ttr list tasks --project ECOM-001 --company TECH-001
```

### Creating Multiple Projects from Template

```bash
# Create multiple similar projects
for env in dev staging production; do
  ttr template create \
    --template api-project \
    --name "API $env" \
    --code "API-$env" \
    --company TECH-001 \
    --params environment=$env
done
```

### Custom Template Workflow

```bash
# 1. Create custom template file
cat > templates/projects/my-custom.yaml << EOF
metadata:
  name: "my-custom"
  description: "My custom template"
  version: "1.0.0"
  tags: ["custom"]
  category: "custom"
spec:
  project:
    name: "{{project_name}}"
    start_date: "2024-01-01"
    end_date: "2024-12-31"
  tasks:
    - name: "Custom Task"
      priority: "High"
      estimated_hours: 8
  variables:
    project_name:
      type: "string"
      required: true
EOF

# 2. List to verify
ttr template list

# 3. Use the template
ttr template create \
  --template my-custom \
  --name "My Project" \
  --code PROJ-001 \
  --company TECH-001 \
  --params project_name="My Custom Project"
```

---

**See Also:**
- [Project Management](./project-management.md) - Managing created projects
- [Task Management](./task-management.md) - Managing tasks from templates
- [Resource Management](./resource-management.md) - Managing resources from templates

