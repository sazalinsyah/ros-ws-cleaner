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

# 3. Remove package source directory
echo "[1/3] Removing source package directory: $PKG_PATH"
rm -rf "$PKG_PATH"

# 4. Remove targeted build and devel artifacts ONLY for PKG_NAME
echo "[2/3] Cleaning target artifacts for '$PKG_NAME'..."
rm -rf "$WS_PATH/build/$PKG_NAME"
rm -rf "$WS_PATH/devel/lib/$PKG_NAME"
rm -rf "$WS_PATH/devel/share/$PKG_NAME"
rm -rf "$WS_PATH/devel/include/$PKG_NAME"
rm -f  "$WS_PATH/devel/lib/pkgconfig/$PKG_NAME.pc"

# 5. Incremental rebuild of workspace
echo "[3/3] Updating workspace with catkin_make..."
cd "$WS_PATH"
catkin_make

echo ""
echo "Successfully removed '$PKG_NAME' without deleting other compiled packages!"
echo "Run the following command in your terminal to update your environment:"
echo "  source $WS_PATH/devel/setup.bash"