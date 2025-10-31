# Troubleshooting Guide

This guide helps you diagnose and resolve common issues when using TaskTaskRevolution.

> **Related Documentation:**
> - [Getting Started](Home-EN) - Initial setup and configuration
> - [CLI Reference](./cli-reference.md) - Command reference
> - [Configuration Guide](Configuration-EN) - Configuration options

## Common Issues

### Entity Not Found Errors

#### Project Not Found

**Error Message:**
```
ProjectNotFound { code: "PROJ-001" }
```

**Solutions:**
1. Verify project code is correct: `ttr list projects --company TECH-001`
2. Check project exists in the correct company context
3. Verify company code is correct: `ttr list companies`
4. Check file structure: Projects should be in `.ttr/companies/{COMPANY}/projects/`

#### Task Not Found

**Error Message:**
```
TaskNotFound { code: "TASK-001" }
```

**Solutions:**
1. Verify task code is correct: `ttr list tasks --project PROJ-001 --company TECH-001`
2. Check task exists in the specified project
3. Verify project and company codes are correct
4. Check file structure: Tasks should be in `.ttr/companies/{COMPANY}/projects/{PROJECT}/tasks/`

#### Resource Not Found

**Error Message:**
```
ResourceNotFound { code: "DEV-001" }
```

**Solutions:**
1. Verify resource code is correct: `ttr list resources --company TECH-001`
2. Check resource exists in the correct company/project context
3. Verify resource scope (Company vs Project)
4. Check file structure: Resources should be in `.ttr/companies/{COMPANY}/resources/` or `.ttr/companies/{COMPANY}/projects/{PROJECT}/resources/`

#### Company Not Found

**Error Message:**
```
CompanyNotFound { code: "TECH-001" }
```

**Solutions:**
1. Verify company code is correct: `ttr list companies`
2. Check workspace is initialized: `ttr init`
3. Verify file structure: Company should be in `.ttr/companies/{COMPANY}/`

### Validation Errors

#### Project Validation Failed

**Error Message:**
```
ProjectValidationFailed { details: "..." }
```

**Common Causes:**
- Invalid date format (must be YYYY-MM-DD)
- End date before start date
- Missing required fields
- Invalid project code format

**Solutions:**
1. Check date format: Use ISO 8601 format (YYYY-MM-DD)
2. Verify start date is before end date
3. Check required fields are provided
4. Validate project code format
5. Run validation: `ttr validate`

#### Task Validation Failed

**Error Message:**
```
TaskValidationFailed { details: "..." }
```

**Common Causes:**
- Invalid date format
- Due date before start date
- Missing required fields
- Invalid task code format

**Solutions:**
1. Check date format: Use ISO 8601 format (YYYY-MM-DD)
2. Verify start date is before due date
3. Check required fields are provided
4. Validate task code format
5. Run validation: `ttr validate`

#### Resource Validation Failed

**Error Message:**
```
ResourceValidationFailed { details: "..." }
```

**Common Causes:**
- Invalid email format
- Invalid resource type
- Missing required fields
- Invalid resource code format

**Solutions:**
1. Verify email format is valid
2. Check resource type is valid
3. Ensure required fields are provided
4. Validate resource code format
5. Run validation: `ttr validate`

### Configuration Errors

#### Configuration Not Found

**Error Message:**
```
ConfigurationNotFound { path: "..." }
```

**Solutions:**
1. Verify workspace is initialized: `ttr init`
2. Check `config.yaml` exists in workspace root
3. Reinitialize workspace if needed: `ttr init --name "Your Name" --email "your@email.com" --company "Your Company"`

#### Configuration Invalid

**Error Message:**
```
ConfigurationInvalid { field: "...", value: "...", reason: "..." }
```

**Solutions:**
1. Check configuration file: `cat config.yaml`
2. Verify field values are correct
3. Check configuration schema documentation
4. Fix invalid values and retry

### Business Logic Errors

#### Task Assignment Failed

**Error Message:**
```
TaskAssignmentFailed { reason: "..." }
```

**Common Causes:**
- Resource already at maximum capacity
- WIP limits exceeded
- Resource not available
- Invalid resource assignment

**Solutions:**
1. Check resource WIP status: `ttr wip status --resource DEV-001`
2. Verify resource is available: `ttr resource describe --code DEV-001`
3. Check current task assignments: `ttr list tasks --resource DEV-001`
4. Adjust WIP limits if needed: `ttr wip set --resource DEV-001 --max-tasks 6`

#### Circular Dependency Detected

**Error Message:**
```
CircularDependency { task_codes: "..." }
```

**Solutions:**
1. Review dependency chain: `ttr task dependency summary --project PROJ-001`
2. Identify circular path in error message
3. Remove dependency that creates cycle: `ttr unlink tasks --from TASK-A --to TASK-B --project PROJ-001`
4. Reorganize task dependencies to avoid cycles

#### Modification Not Allowed

**Error Message:**
```
ModificationNotAllowed { entity: "...", state: "...", reason: "..." }
```

**Solutions:**
1. Check current entity state: `ttr task describe --code TASK-001`
2. Review state transition rules
3. Update state first if needed: `ttr update task --code TASK-001 --status InProgress`
4. Verify operation is allowed in current state

### I/O Errors

#### File Not Found

**Error Message:**
```
FileNotFound { path: "..." }
```

**Solutions:**
1. Check file path is correct
2. Verify workspace structure exists
3. Run validation to check structure: `ttr validate`
4. Recreate missing files if necessary

#### File Read Error

**Error Message:**
```
FileReadError { path: "...", details: "..." }
```

**Solutions:**
1. Check file permissions: `ls -la .ttr/`
2. Verify file is not corrupted
3. Check disk space: `df -h`
4. Try recreating entity if file is corrupted

#### File Write Error

**Error Message:**
```
FileWriteError { path: "...", details: "..." }
```

**Solutions:**
1. Check write permissions: `ls -la .ttr/`
2. Verify disk space: `df -h`
3. Check directory exists: `ls -la .ttr/companies/`
4. Create directories if missing

### Serialization Errors

#### File Parse Error

**Error Message:**
```
FileParseError { path: "...", format: "...", details: "..." }
```

**Common Causes:**
- Invalid YAML syntax
- Missing required fields
- Invalid data types
- Corrupted file

**Solutions:**
1. Validate YAML syntax: `yamllint .ttr/**/*.yaml`
2. Check file content: `cat .ttr/companies/TECH-001/projects/PROJ-001.yaml`
3. Verify required fields are present
4. Fix YAML syntax errors
5. Restore from backup if file is corrupted

#### Deserialization Error

**Error Message:**
```
DeserializationError { format: "...", details: "..." }
```

**Solutions:**
1. Check data format matches expected schema
2. Verify data types are correct
3. Check for missing or extra fields
4. Review schema documentation

## Specific Command Issues

### Init Command Issues

**Problem:** Workspace initialization fails

**Solutions:**
1. Check if workspace already exists: `ls -la .ttr/`
2. Remove existing workspace if needed: `rm -rf .ttr/`
3. Verify write permissions in current directory
4. Check disk space availability

### Create Command Issues

**Problem:** Cannot create entities

**Solutions:**
1. Verify workspace is initialized: `ls -la .ttr/`
2. Check required fields are provided
3. Verify entity codes are unique
4. Check company/project context is correct

### Link Command Issues

**Problem:** Cannot link tasks

**Solutions:**
1. Verify both tasks exist: `ttr list tasks --project PROJ-001`
2. Check tasks are in the same project
3. Verify no circular dependencies: Check error message for cycle path
4. Check project/company codes are correct

### Query Command Issues

**Problem:** Query returns unexpected results

**Solutions:**
1. Verify query syntax: Check [Query Guide](./query-system.md)
2. Check field names are correct
3. Verify entity type matches: `--entity-type project`
4. Test with simpler query first

### Search Command Issues

**Problem:** Search doesn't find expected results

**Solutions:**
1. Check search syntax: Check [Search Guide](./search-system.md)
2. Verify entity type filter: `--entity-type task`
3. Try different search terms
4. Check file permissions and structure

### Validate Command Issues

**Problem:** Validation reports errors

**Solutions:**
1. Review validation output: `ttr validate`
2. Fix errors one by one
3. Use `--strict` flag for detailed errors
4. Check validation guide for error meanings

### Report Command Issues

**Problem:** Report generation fails

**Solutions:**
1. Verify report type is correct: `--type task`
2. Check filters are valid
3. Verify output directory permissions
4. Check template exists (if using `--template`)

## Performance Issues

### Slow Command Execution

**Solutions:**
1. Check workspace size: `du -sh .ttr/`
2. Reduce data size if workspace is very large
3. Use filters to limit data processed
4. Check system resources: `top` or `htop`

### High Memory Usage

**Solutions:**
1. Reduce workspace size
2. Use pagination for large queries
3. Filter data before processing
4. Close other applications

## File System Issues

### Corrupted Workspace

**Symptoms:**
- Commands fail with parse errors
- Missing data
- Inconsistent state

**Solutions:**
1. Backup current workspace: `cp -r .ttr .ttr.backup`
2. Run validation: `ttr validate --strict`
3. Identify corrupted files
4. Restore from backup or regenerate
5. Use migration tools if available

### Permission Issues

**Solutions:**
1. Check file permissions: `ls -la .ttr/`
2. Fix permissions: `chmod -R u+w .ttr/`
3. Check directory permissions
4. Verify user has write access

## Getting Help

### Diagnostic Commands

```bash
# Check workspace status
ttr validate

# List all entities
ttr list companies
ttr list projects --company TECH-001
ttr list tasks --project PROJ-001 --company TECH-001

# Check configuration
cat config.yaml

# Check file structure
tree .ttr/ -L 3
```

### Debug Information

Enable verbose output:
```bash
# Some commands support --verbose flag
ttr validate --verbose
```

### Reporting Issues

When reporting issues, include:
1. Command that failed
2. Complete error message
3. Workspace structure: `tree .ttr/ -L 3`
4. Configuration: `cat config.yaml`
5. System information: OS, Rust version

## Prevention Tips

1. **Regular Validation**: Run `ttr validate` regularly
2. **Backup Workspace**: Keep backups of `.ttr/` directory
3. **Use Version Control**: Commit workspace to git
4. **Check Before Operations**: Verify entities exist before linking/assigning
5. **Monitor WIP Limits**: Check WIP status regularly
6. **Validate Data**: Use `--strict` validation before critical operations

---

**See Also:**
- [Configuration Guide](Configuration-EN) - Setup and configuration
- [CLI Reference](./cli-reference.md) - Complete command reference
- [Validation Guide](./testing-guide.md) - Validation and testing

