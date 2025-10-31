# API Version Command Guide

The `ttr api-version` command provides tools to manage and validate API versions in TaskTaskRevolution. This command helps ensure compatibility between different versions of the API and assists in migration between versions.

## Overview

TaskTaskRevolution uses a Kubernetes/Backstage-inspired API versioning system. Each API version has a contract that defines supported features, deprecated features, and compatibility rules. The `ttr api-version` command allows you to:

- List all available API versions
- Get detailed information about a specific version
- Check compatibility between versions
- Validate queries against specific versions
- Generate migration guides

## Command Syntax

```bash
ttr api-version <subcommand> [options]
```

## Available Subcommands

### List Versions

List all available API versions with their supported features.

```bash
ttr api-version list
```

**Example Output:**
```
📋 Available API Versions:

🔹 v1.0.0 - 5 funcionalidades
   ✅ Basic query operations
   ✅ Company management
   ✅ Project management
   ✅ Task management
   ✅ Resource management

🔹 v1.1.0 - 7 funcionalidades
   ✅ Basic query operations
   ✅ Company management
   ✅ Project management
   ✅ Task management
   ✅ Resource management
   ✅ Timezone support
   ✅ Advanced filtering

📌 Current version: v1.1.0
📌 Minimum supported version: v1.0.0
```

### Version Information

Get detailed information about a specific API version.

```bash
ttr api-version info <version>
```

**Arguments:**
- `<version>` - The API version (e.g., `v1.0.0`, `v1.1.0`)

**Example:**
```bash
ttr api-version info v1.1.0
```

**Example Output:**
```
📊 Version Information v1.1.0

✅ Funcionalidades Suportadas:
   • Basic query operations
   • Company management
   • Project management
   • Task management
   • Resource management
   • Timezone support
   • Advanced filtering

⚠️  Funcionalidades Depreciadas:
   • (none)

📖 Migration Guide:
   No breaking changes from v1.0.0
```

### Check Compatibility

Check compatibility between two API versions.

```bash
ttr api-version check <requested> <current>
```

**Arguments:**
- `<requested>` - The requested API version
- `<current>` - The current API version

**Example:**
```bash
ttr api-version check v1.1.0 v1.0.0
```

**Example Output:**
```
🔍 Compatibility Check

📥 Requested Version: v1.1.0
📤 Current Version: v1.0.0

✅ Compatible

🆕 Novas Funcionalidades:
   • Timezone support
   • Advanced filtering
```

**Incompatible Example:**
```
🔍 Compatibility Check

📥 Requested Version: v2.0.0
📤 Current Version: v1.1.0

❌ Incompatible

💥 Breaking Changes:
   • Query syntax has changed
   • Company structure updated
```

### Validate Query

Validate a query JSON file against a specific API version.

```bash
ttr api-version validate <version> <query-file>
```

**Arguments:**
- `<version>` - The API version to validate against
- `<query-file>` - Path to JSON file containing the query

**Example:**

1. Create a query file (`query.json`):
```json
{
  "entity_type": "project",
  "filters": [
    {
      "field": "status",
      "operator": "equals",
      "value": "active"
    }
  ]
}
```

2. Validate against version:
```bash
ttr api-version validate v1.1.0 query.json
```

**Example Output:**
```
🔍 Query Validation against v1.1.0

✅ Query valid for this version
```

**Invalid Query Example:**
```
🔍 Query Validation against v1.0.0

❌ Query invalid for this version
   Erro: Timezone filters are not supported in v1.0.0
```

### Migration Guide

Generate a migration guide between two API versions.

```bash
ttr api-version migrate <from> <to>
```

**Arguments:**
- `<from>` - Source API version
- `<to>` - Target API version

**Example:**
```bash
ttr api-version migrate v1.0.0 v1.1.0
```

**Example Output:**
```
📖 Migration Guide: v1.0.0 → v1.1.0

🔄 Version Changes:
   • Added timezone support in queries
   • Added advanced filtering options
   • No breaking changes

🆕 New Features Available:
   • Timezone support
   • Advanced filtering

📋 Specific Migration Guide:
   To migrate queries from v1.0.0 to v1.1.0:
   1. Update your queries to use timezone-aware dates
   2. You can now use advanced filtering with multiple operators
   3. No code changes required - fully backward compatible
```

## Use Cases

### Before Migrating to a New Version

```bash
# Check if your current version is compatible with the new version
ttr api-version check v1.1.0 v1.0.0

# Get migration guide
ttr api-version migrate v1.0.0 v1.1.0
```

### Validating Queries

Before deploying queries in production, validate them against your target API version:

```bash
# Validate all queries in your project
for query in queries/*.json; do
  echo "Validating $query..."
  ttr api-version validate v1.1.0 "$query"
done
```

### Checking Feature Availability

```bash
# Check what features are available in a version
ttr api-version info v1.1.0
```

## Integration with Manifests

The API versioning system is integrated with YAML manifests. Each manifest should include an `apiVersion` field:

```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Project
metadata:
  name: "My Project"
  code: "PROJ-001"
# ...
```

You can use `ttr migrate` to update all manifests to the latest API version:

```bash
ttr migrate api-version
```

## Related Documentation

- [API Version Policy](API-Version-Policy-EN) - Detailed versioning policy
- [Migration Guide](Migration-Guide-EN) - General migration procedures
- [Query System](Query-System-EN) - Query syntax and usage
- [CLI Reference](CLI-Reference-EN) - Complete CLI reference

## Troubleshooting

### Version Not Found

If you get a "Version not found" error:

```bash
# List all available versions
ttr api-version list

# Use one of the listed versions
```

### Query Validation Fails

If query validation fails:

1. Check the error message for specific issues
2. Use `ttr api-version info <version>` to see supported features
3. Use `ttr api-version migrate` to see required changes

### Compatibility Issues

If versions are incompatible:

1. Check breaking changes: `ttr api-version migrate <from> <to>`
2. Review migration guide for required updates
3. Update your code/queries accordingly

## Best Practices

1. **Always validate queries** before deploying to production
2. **Check compatibility** before upgrading to a new version
3. **Use migration guides** when moving between versions
4. **Stay on supported versions** - check minimum supported version
5. **Test in development** before upgrading production

## Examples

### Complete Migration Workflow

```bash
# 1. Check current version in manifests
grep "apiVersion" companies/*/projects/*/*.yaml | head -1

# 2. Check compatibility
ttr api-version check v1.1.0 v1.0.0

# 3. Get migration guide
ttr api-version migrate v1.0.0 v1.1.0 > migration-guide.txt

# 4. Validate existing queries
for query in queries/*.json; do
  ttr api-version validate v1.1.0 "$query"
done

# 5. Update manifests
ttr migrate api-version
```

### Validating Multiple Queries

```bash
#!/bin/bash
# validate-all-queries.sh

VERSION="v1.1.0"
FAILED=0

for query_file in queries/*.json; do
  if ! ttr api-version validate "$VERSION" "$query_file" > /dev/null 2>&1; then
    echo "❌ $query_file failed validation"
    FAILED=$((FAILED + 1))
  else
    echo "✅ $query_file is valid"
  fi
done

if [ $FAILED -eq 0 ]; then
  echo "All queries are valid for $VERSION"
  exit 0
else
  echo "$FAILED query(s) failed validation"
  exit 1
fi
```

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31

