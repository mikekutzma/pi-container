# Pi Container

A containerized environment for running the pi coding agent in isolation using Podman.

## Features

- **Isolated environment**: Run pi in a clean, reproducible container
- **Pre-installed tools**: 
  - [pi-coding-agent](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent)
  - [uv](https://docs.astral.sh/uv/) - Fast Python package manager
  - [Rust](https://rustup.rs/) - Rust toolchain via rustup
- **Persistent configuration**: Your `~/.pi` config is mounted into the container
- **Directory mapping**: Current directory is accessible in the container

## Building

Build the container image:

```bash
./build.sh
```

This creates a `pi-container:latest` image with all required tools.

## Running

Run pi in a container from any directory:

```bash
./run-pi.sh [pi-flags]
```

Examples:
```bash
./run-pi.sh                          # Start pi normally
./run-pi.sh --model claude-sonnet    # Use specific model
./run-pi.sh --help                   # Show pi help
```

## Installation (Fish Shell)

To make `run-pi.sh` available from anywhere as `pi-container`, add this to your Fish config:

## Quick Install (Recommended)

Run these commands in your terminal:

```fish
# 1. Create a bin directory if it doesn't exist
mkdir -p ~/bin

# 2. Create a symlink to the run script
ln -s $(pwd)/run-pi.sh ~/bin/pi-container

# 3. Ensure ~/bin is in your PATH
# Add this to ~/.config/fish/config.fish if not already present:
fish_add_path ~/bin

# 4. Reload your Fish config
source ~/.config/fish/config.fish
```

Now you can run `pi-container` from anywhere!

## Alternative: Fish Function

If you prefer a Fish function instead of a symlink, add this to `~/.config/fish/config.fish`:

```fish
# Assuming this repo was cloned to ~/pi-container
function pi-container
    $HOME/pi-container/run-pi.sh $argv
end
```

Then reload:

```fish
source ~/.config/fish/config.fish
```

## How It Works

- The `run-pi.sh` script:
  - Maps your current directory to `/root/$(basename $PWD)` in the container
  - Mounts `~/.pi` for persistent configuration
  - Sets the working directory to the mapped directory
  - Passes all arguments to the `pi` command
  - Removes the container after exit (no cleanup needed)

- The `:Z` flag on volume mounts handles SELinux labeling (safe on non-SELinux systems)

## Requirements

- Podman installed on your system
- macOS or Linux (untested on Windows)
