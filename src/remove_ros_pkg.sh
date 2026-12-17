#!/usr/bin/env bash

set -e # Exit immediately if a command fails

# Check if package name argument is provided
if [ -z "$1" ]; then
    echo "Error: No package name specified."
    echo "Usage: $0 <package_name> [workspace_path]"
    echo "Example: $0 my_package ~/catkin_ws"
    exit 1
fi

PKG_NAME="$1"
WS_PATH="${2:-$HOME/catkin_ws}"

# Expand tilde if provided in workspace path
WS_PATH="${WS_PATH/#\~/$HOME}"
PKG_PATH="$WS_PATH/src/$PKG_NAME"

# 1. Validate paths
if [ ! -d "$WS_PATH" ]; then
    echo "Error: Workspace '$WS_PATH' does not exist."
    exit 1
fi

if [ ! -d "$PKG_PATH" ]; then
    echo "Error: Package '$PKG_NAME' not found in '$WS_PATH/src/'."
    exit 1
fi

# 2. Confirm removal
read -p "Are you sure you want to delete '$PKG_NAME' from $WS_PATH? (y/N): " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "Operation canceled."
    exit 0
fi

# 3. Remove package directory
echo "[1/3] Removing package directory: $PKG_PATH"
rm -rf "$PKG_PATH"

# 4. Clean build and devel
echo "[2/3] Cleaning build/ and devel/ artifacts..."
rm -rf "$WS_PATH/build" "$WS_PATH/devel"

# 5. Rebuild workspace
echo "[3/3] Rebuilding workspace..."
cd "$WS_PATH"
catkin_make

echo ""
echo "Successfully removed '$PKG_NAME'!"
echo "Run the following command in your terminal to update your current environment:"
echo "  source $WS_PATH/devel/setup.bash"