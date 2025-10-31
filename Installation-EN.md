# Installation Guide

This guide will help you install TaskTaskRevolution on your system.

## Prerequisites

- **Rust**: Version 1.70 or later
- **Cargo**: Comes with Rust installation
- **Git**: For cloning the repository (optional, if installing from source)
- **System Requirements**: 
  - Linux, macOS, or Windows
  - At least 100 MB free disk space

## Installation Methods

### Method 1: Install from Source (Recommended)

This is the recommended method for getting the latest features and bug fixes.

#### Step 1: Clone the Repository

```bash
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
```

#### Step 2: Build the Project

```bash
# Build in release mode (recommended for production)
cargo build --release

# The binary will be at: target/release/ttr
```

#### Step 3: Install the Binary

```bash
# Install globally using Cargo
cargo install --path .

# Or manually copy the binary to your PATH
# Linux/macOS:
sudo cp target/release/ttr /usr/local/bin/

# Windows: Add to PATH manually
```

#### Step 4: Verify Installation

```bash
ttr --version
# Should output: ttr 0.7.0
```

### Method 2: Install via Cargo (from crates.io)

If the project is published on crates.io:

```bash
cargo install task-task-revolution
```

### Method 3: Download Pre-built Binaries

Pre-built binaries may be available in the [Releases](https://github.com/flaviogranato/tasktaskrevolution/releases) page.

1. Download the appropriate binary for your platform
2. Extract and add to your PATH
3. Verify installation with `ttr --version`

## Platform-Specific Instructions

### Linux

#### Using Package Manager (if available)

Some distributions may provide packages. Check your distribution's package repository.

#### Manual Installation

```bash
# Build from source
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
cargo build --release
sudo cp target/release/ttr /usr/local/bin/
```

### macOS

#### Using Homebrew (if available)

```bash
brew install task-task-revolution
```

#### Manual Installation

```bash
# Build from source
git clone https://github.com/flaviogranato/tasktaskrevolution.git
cd tasktaskrevolution
cargo build --release
sudo cp target/release/ttr /usr/local/bin/
```

### Windows

#### Using Chocolatey (if available)

```choco
choco install task-task-revolution
```

#### Manual Installation

1. Install Rust from [rustup.rs](https://rustup.rs/)
2. Open PowerShell or Command Prompt
3. Clone and build:
   ```powershell
   git clone https://github.com/flaviogranato/tasktaskrevolution.git
   cd tasktaskrevolution
   cargo build --release
   ```
4. Add `target\release\` to your PATH environment variable
5. Restart your terminal

## Post-Installation

### Initialize Your Workspace

After installation, initialize your workspace:

```bash
ttr init --name "Your Name" --email "your@email.com" --company "Your Company"
```

### Verify Shell Completions

Generate shell completions for better CLI experience:

```bash
# For bash
ttr completions --shell bash --install

# For zsh
ttr completions --shell zsh --install

# For fish
ttr completions --shell fish --install

# For PowerShell
ttr completions --shell powershell --install
```

## Troubleshooting

### Issue: Command not found

**Solution**: Ensure the binary is in your PATH:
- Linux/macOS: Check `/usr/local/bin/` or `~/.cargo/bin/`
- Windows: Check environment variables

### Issue: Permission denied

**Solution**: Use `sudo` for system-wide installation or install to `~/.cargo/bin/`

### Issue: Rust version too old

**Solution**: Update Rust:
```bash
rustup update
```

### Issue: Build fails

**Solution**: 
1. Ensure you have the latest Rust toolchain: `rustup update`
2. Check system dependencies (C compiler, etc.)
3. Review error messages for specific requirements

## Next Steps

- See [Quick Start Guide](./quick-start.md) for your first steps
- Read [Configuration Guide](./configuration.md) for setup options
- Check [CLI Reference](#cli-reference.md) for all available commands

## Uninstallation

### Remove Binary

```bash
# If installed via cargo install
cargo uninstall task-task-revolution

# If installed manually
sudo rm /usr/local/bin/ttr  # Linux/macOS
# Windows: Remove from PATH manually
```

### Remove Workspace Data

Your workspace data is stored in your project directory. Simply remove the workspace if you want to clean up:

```bash
# Remove workspace configuration
rm -rf .ttr/
rm config.yaml
```

---

**Version:** v0.7.0  
**Last Updated:** 2025-01-31

