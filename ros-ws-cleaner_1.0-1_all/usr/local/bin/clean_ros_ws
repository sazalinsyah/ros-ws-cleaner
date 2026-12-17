#!/usr/bin/env bash

set -e # Exit immediately if a command fails

# Optional workspace path argument (defaults to ~/catkin_ws)
WS_PATH="${1:-$HOME/catkin_ws}"
WS_PATH="${WS_PATH/#\~/$HOME}"
SRC_PATH="$WS_PATH/src"

# 1. Validate workspace and src directory
if [ ! -d "$SRC_PATH" ]; then
    echo "Error: Source directory '$SRC_PATH' does not exist."
    exit 1
fi

# 2. Find all items in src/ EXCEPT the 4 protected packages and CMakeLists.txt
mapfile -t ITEMS_TO_DELETE < <(find "$SRC_PATH" -mindepth 1 -maxdepth 1 \
    ! -name "turtlebot3" \
    ! -name "turtlebot3_msgs" \
    ! -name "turtlebot3_simulations" \
    ! -name "DynamixelSDK" \
    ! -name "CMakeLists.txt")

# Exit early if nothing needs to be deleted
if [ ${#ITEMS_TO_DELETE[@]} -eq 0 ]; then
    echo "Workspace is already clean. Only the protected packages and CMakeLists.txt exist in '$SRC_PATH'."
    exit 0
fi

# 3. Preview items and ask for confirmation
echo "The following items in '$SRC_PATH' will be PERMANENTLY deleted:"
for item in "${ITEMS_TO_DELETE[@]}"; do
    echo "  - $(basename "$item")"
done
echo ""

read -p "Are you sure you want to delete these items and rebuild '$WS_PATH'? (y/N): " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "Operation canceled."
    exit 0
fi

# 4. Remove unkept items from src/
echo "[1/3] Removing unlisted packages and files from $SRC_PATH..."
for item in "${ITEMS_TO_DELETE[@]}"; do
    rm -rf "$item"
done

# 5. Clean build and devel artifacts
echo "[2/3] Cleaning build/ and devel/ artifacts..."
rm -rf "$WS_PATH/build" "$WS_PATH/devel"

# 6. Rebuild workspace
echo "[3/3] Rebuilding workspace..."
cd "$WS_PATH"
catkin_make

echo ""
echo "Workspace reset complete!"
echo "Run the following command in your terminal to update your current environment:"
echo "  source $WS_PATH/devel/setup.bash"