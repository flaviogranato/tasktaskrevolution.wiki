# Configuration Guide

Learn how to configure TaskTaskRevolution for your needs.

## Configuration File

The main configuration file is `config.yaml` in your workspace root. It's created automatically when you run `ttr init`.

## Basic Configuration

### Initial Setup

```bash
ttr init \
  --name "Your Name" \
  --email "your@email.com" \
  --company "Your Company" \
  --timezone "UTC" \
  --work-hours-start "09:00" \
  --work-hours-end "18:00" \
  --work-days "monday,tuesday,wednesday,thursday,friday"
```

### Configuration File Structure

The generated `config.yaml` looks like:

```yaml
apiVersion: tasktaskrevolution.io/v1alpha1
kind: Config
metadata:
  createdBy: "your@email.com"
  createdAt: "2025-01-31T12:00:00Z"
spec:
  manager:
    name: "Your Name"
    email: "your@email.com"
  company:
    name: "Your Company"
  timezone: "UTC"
  workHours:
    start: "09:00"
    end: "18:00"
  workDays:
    - "monday"
    - "tuesday"
    - "wednesday"
    - "thursday"
    - "friday"
```

## Advanced Configuration

### Timezone Settings

```yaml
spec:
  timezone: "America/New_York"  # Use IANA timezone names
```

Common timezones:
- `UTC` - Coordinated Universal Time
- `America/New_York` - Eastern Time
- `America/Los_Angeles` - Pacific Time
- `Europe/London` - Greenwich Mean Time
- `Europe/Paris` - Central European Time
- `Asia/Tokyo` - Japan Standard Time

### Working Hours

```yaml
spec:
  workHours:
    start: "08:00"    # 24-hour format (HH:MM)
    end: "17:00"      # 24-hour format (HH:MM)
```

### Working Days

```yaml
spec:
  workDays:
    - "monday"
    - "tuesday"
    - "wednesday"
    - "thursday"
    - "friday"
    # Options: monday, tuesday, wednesday, thursday, friday, saturday, sunday
```

### Multi-Company Setup

If you manage multiple companies, each company can have its own configuration in `companies/<CODE>/company.yaml`.

## Environment Variables

Some settings can be overridden via environment variables:

```bash
export TTR_TIMEZONE="America/New_York"
export TTR_WORK_HOURS_START="09:00"
export TTR_WORK_HOURS_END="18:00"
```

## CLI Configuration

### Default Values

You can set default values for common parameters:

```bash
# Set default company
export TTR_DEFAULT_COMPANY="TECH-001"

# Set default timezone
export TTR_TIMEZONE="UTC"
```

### Verbose Output

Enable verbose/debug output:

```bash
ttr --verbose <command>
# or
ttr --debug <command>
```

### JSON Output

Request JSON output for commands:

```bash
ttr list projects --format json
ttr query --query "status=active" --format json
```

## Validation

Validate your configuration:

```bash
# Validate entire system
ttr validate system

# Validate specific configuration
ttr validate config
```

## Configuration Best Practices

1. **Use Descriptive Names**: Choose clear names for companies and projects
2. **Consistent Timezones**: Use consistent timezone settings across related projects
3. **Working Hours**: Set realistic working hours that match your team's schedule
4. **Version Control**: Commit `config.yaml` to version control (without sensitive data)
5. **Backup**: Regularly backup your configuration files

## Troubleshooting

### Issue: Configuration not found

**Solution**: Ensure you're in a workspace directory with `config.yaml`:
```bash
# Check if config exists
ls config.yaml

# Initialize if missing
ttr init
```

### Issue: Invalid timezone

**Solution**: Use valid IANA timezone names:
```bash
# List valid timezones
ttr timezone list

# Set valid timezone
ttr init --timezone "America/New_York"
```

### Issue: Working hours not respected

**Solution**: Verify timezone and working hours are correctly set:
```bash
ttr validate system
```

## Next Steps

- Read [User Guides](#) for feature-specific configuration
- Check [Schema Documentation](Home-EN) for complete schema reference
- See [Migration Guide](#migration-guide.md) for configuration changes

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31

