# Test Data Command Guide

The `ttr test-data` command provides comprehensive data validation tools for TaskTaskRevolution entities. This command helps developers and QA engineers validate data integrity, identify issues, and generate detailed validation reports.

## Overview

The test data validation system checks:
- **Data integrity** - Missing required fields, invalid references
- **Reference consistency** - Code-to-ID mappings, foreign key relationships
- **Business rules** - Date ranges, resource allocations, dependencies
- **Schema compliance** - YAML structure, field types, formats

## Command Syntax

```bash
ttr test-data <subcommand> [options]
```

## Available Subcommands

### Run Validation

Run data validation for entities.

```bash
ttr test-data run [options]
```

**Options:**

| Option | Description | Default |
|--------|-------------|---------|
| `-e, --entity <type>` | Entity type (company, project, task, resource, all) | `all` |
| `--format <format>` | Output format (json, html, csv) | `json` |
| `-o, --output <path>` | Output file path | `./validation-results.json` |
| `-v, --verbose` | Verbose output | `false` |
| `--report` | Generate detailed report | `false` |
| `--include-warnings` | Include warnings in output | `false` |
| `--strict` | Fail on validation errors | `false` |

**Examples:**

```bash
# Validate all entities
ttr test-data run

# Validate only projects
ttr test-data run --entity project

# Validate with verbose output
ttr test-data run --entity task --verbose

# Validate and generate HTML report
ttr test-data run --format html --output validation.html --report

# Validate with strict mode (fails on errors)
ttr test-data run --strict
```

### Generate Report

Generate a validation report from previous results.

```bash
ttr test-data report [options]
```

**Options:**

| Option | Description | Default |
|--------|-------------|---------|
| `-i, --input <path>` | Input file with validation results | `./validation-results.json` |
| `-o, --output <path>` | Output file for report | `./data-validation-report.html` |
| `--format <format>` | Report format (html, json, csv) | `html` |
| `--detailed` | Include detailed validation results | `false` |

**Examples:**

```bash
# Generate HTML report
ttr test-data report --input validation-results.json --output report.html

# Generate CSV report
ttr test-data report --format csv --output report.csv

# Generate detailed HTML report
ttr test-data report --detailed --output detailed-report.html
```

### Validate Specific Entity

Validate a specific entity by ID or code.

```bash
ttr test-data validate [options]
```

**Options:**

| Option | Description | Default |
|--------|-------------|---------|
| `-e, --entity <type>` | Entity type (required) | - |
| `-i, --id <id>` | Entity ID or code | - |
| `--format <format>` | Output format (json, html, csv) | `json` |
| `-o, --output <path>` | Output file path | `./entity-validation.json` |
| `-v, --verbose` | Verbose output | `false` |

**Examples:**

```bash
# Validate a specific project
ttr test-data validate --entity project --id PROJ-001

# Validate a specific task
ttr test-data validate --entity task --id TASK-123 --verbose

# Validate all tasks in a project (no ID specified)
ttr test-data validate --entity task
```

## Validation Checks

### Company Validation

- Required fields (name, code)
- Company code uniqueness
- Valid metadata structure
- Budget settings validation

### Project Validation

- Required fields (name, code, dates)
- Project code uniqueness within company
- Valid date ranges (start < end)
- Company reference exists
- Budget validation
- Resource allocation consistency

### Task Validation

- Required fields (name, code, dates)
- Task code uniqueness within project
- Valid date ranges
- Project reference exists
- Resource assignment validation
- Dependency consistency
- Status transitions

### Resource Validation

- Required fields (name, code, email)
- Resource code uniqueness
- Valid email format
- Valid timezone
- Working hours validation
- Capacity and allocation consistency
- Company reference validation

## Output Formats

### JSON Format

Structured JSON with summary and detailed results:

```json
{
  "summary": {
    "total_entities": 100,
    "valid_entities": 95,
    "invalid_entities": 5,
    "entities_with_errors": 5,
    "entities_with_warnings": 10,
    "total_errors": 12,
    "total_warnings": 15,
    "success_rate": 95.0
  },
  "results": [
    {
      "entity_type": "Project",
      "entity_id": "PROJ-001",
      "errors": [
        {
          "field": "end_date",
          "expected": "date after start_date",
          "actual": "2024-01-01",
          "message": "Project end date must be after start date"
        }
      ],
      "warnings": []
    }
  ]
}
```

### HTML Format

Visual HTML report with:
- Summary statistics dashboard
- Color-coded results (green=valid, red=invalid, yellow=warnings)
- Expandable error details
- Search and filter capabilities

### CSV Format

Tabular CSV with columns:
- Entity Type
- Entity ID
- Status (Valid/Invalid)
- Error Count
- Warning Count
- Error Details
- Warning Details

## Use Cases

### CI/CD Integration

```bash
#!/bin/bash
# validate-in-ci.sh

echo "Running data validation..."

# Run validation with strict mode
if ! ttr test-data run --entity all --strict --output validation.json; then
  echo "❌ Validation failed"
  ttr test-data report --input validation.json --output validation-report.html
  exit 1
fi

echo "✅ All validations passed"
```

### Pre-Deployment Validation

```bash
# Validate all entities before deployment
ttr test-data run --entity all \
  --format html \
  --output pre-deployment-validation.html \
  --report \
  --include-warnings

# Check exit code
if [ $? -eq 0 ]; then
  echo "✅ Ready for deployment"
else
  echo "❌ Validation errors found"
fi
```

### Troubleshooting Specific Issues

```bash
# Validate a specific problematic entity
ttr test-data validate \
  --entity project \
  --id PROJ-001 \
  --verbose \
  --format html \
  --output issue-report.html
```

### Regular Health Checks

```bash
# Daily validation check
ttr test-data run \
  --entity all \
  --format json \
  --output daily-validation-$(date +%Y%m%d).json \
  --include-warnings

# Generate trend report
ttr test-data report \
  --input daily-validation-$(date +%Y%m%d).json \
  --format html \
  --output daily-report.html
```

## Understanding Results

### Summary Statistics

- **Total Entities**: Number of entities validated
- **Valid Entities**: Entities with no errors
- **Invalid Entities**: Entities with at least one error
- **Entities with Warnings**: Entities with warnings but no errors
- **Total Errors**: Count of all error messages
- **Total Warnings**: Count of all warning messages
- **Success Rate**: Percentage of valid entities

### Error Types

1. **Required Field Missing**: A required field is absent
2. **Invalid Reference**: Reference to non-existent entity
3. **Invalid Format**: Value doesn't match expected format
4. **Business Rule Violation**: Violates business logic (e.g., date ranges)
5. **Schema Violation**: Structure doesn't match schema

### Warning Types

1. **Deprecated Field**: Field is deprecated but still valid
2. **Optional Best Practice**: Missing optional but recommended field
3. **Performance Warning**: Configuration that may impact performance

## Best Practices

1. **Run validation regularly** - Schedule daily/weekly validation runs
2. **Use strict mode in CI/CD** - Fail builds on validation errors
3. **Include warnings** - Review warnings even if not blocking
4. **Save results** - Keep validation history for trending
5. **Validate before changes** - Run validation before major updates
6. **Use specific entity validation** - Validate specific entities during troubleshooting

## Integration Examples

### GitHub Actions

```yaml
name: Data Validation

on: [push, pull_request]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions-rs/toolchain@v1
        with:
          toolchain: stable
      - name: Install TTR
        run: cargo install --path .
      - name: Run Validation
        run: |
          ttr test-data run --strict --entity all
        continue-on-error: false
```

### Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

echo "Running data validation..."

ttr test-data run --entity all --strict --output /tmp/validation.json

if [ $? -ne 0 ]; then
  echo "❌ Validation failed. Fix errors before committing."
  ttr test-data report --input /tmp/validation.json --format html --output /tmp/validation.html
  echo "Report saved to /tmp/validation.html"
  exit 1
fi

echo "✅ Validation passed"
exit 0
```

## Related Documentation

- [Testing Guide](Testing-Guide-EN) - General testing information
- [Validate Command](CLI-Reference-EN#validate) - CLI validate command
- [Troubleshooting Guide](Troubleshooting-Guide-EN) - Common issues and solutions

## Troubleshooting

### Validation Takes Too Long

If validation is slow:

```bash
# Validate specific entity types instead of all
ttr test-data run --entity project

# Use JSON format (faster than HTML)
ttr test-data run --format json
```

### Too Many Errors

If you see many errors:

1. Start with a specific entity type:
   ```bash
   ttr test-data run --entity company --verbose
   ```

2. Fix one type at a time
3. Use strict mode to prevent committing invalid data

### False Positives

If validation reports false errors:

1. Check the error message details
2. Verify entity references exist
3. Check date formats and ranges
4. Review business rules in documentation

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31  
**Target Audience:** Developers, QA Engineers, DevOps

