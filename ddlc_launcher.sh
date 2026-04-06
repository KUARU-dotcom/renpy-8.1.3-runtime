#!/bin/bash
# Doki Doki Literature Club - Ren'Py 8.1.3 PortMaster Launcher
# For R36S / Arch Linux ARM64 / aarch64

set -e

# Determine script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
GAME_DIR="$SCRIPT_DIR/DDLC"  # Adjust if different
PORT_NAME="ddlc"
RUNTIME_DIR="$SCRIPT_DIR/runtimes/renpy_8.1.3"
LIBS_DIR="$SCRIPT_DIR/libs"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Doki Doki Literature Club - PortMaster Launcher ===${NC}"
echo "Script Dir: $SCRIPT_DIR"
echo "Libs Dir: $LIBS_DIR"

# Check if game exists
if [ ! -d "$GAME_DIR" ]; then
    echo -e "${RED}ERROR: Game directory not found at '$GAME_DIR'${NC}"
    echo "Please make sure DDLC game files are in: $SCRIPT_DIR/DDLC"
    exit 1
fi

# Create runtime directory if it doesn't exist
mkdir -p "$RUNTIME_DIR"

# Find squashfs file
SQUASHFS_FILE=""
if [ -f "$LIBS_DIR/renpy_8.1.3_aarch64.squashfs" ]; then
    SQUASHFS_FILE="$LIBS_DIR/renpy_8.1.3_aarch64.squashfs"
elif [ -f "$LIBS_DIR/renpy_8.1.3_aarch64_full.squashfs" ]; then
    SQUASHFS_FILE="$LIBS_DIR/renpy_8.1.3_aarch64_full.squashfs"
else
    echo -e "${RED}ERROR: squashfs runtime not found in $LIBS_DIR${NC}"
    echo "Expected: renpy_8.1.3_aarch64.squashfs or renpy_8.1.3_aarch64_full.squashfs"
    exit 1
fi

echo "Runtime File: $SQUASHFS_FILE"

# Unmount if already mounted
if mountpoint -q "$RUNTIME_DIR" 2>/dev/null; then
    echo -e "${YELLOW}Unmounting previous runtime...${NC}"
    sudo umount "$RUNTIME_DIR" 2>/dev/null || true
fi

# Mount squashfs
echo -e "${YELLOW}Mounting runtime...${NC}"
sudo mount -o loop,ro "$SQUASHFS_FILE" "$RUNTIME_DIR" || {
    echo -e "${RED}ERROR: Failed to mount runtime${NC}"
    exit 1
}

echo -e "${GREEN}Runtime mounted successfully${NC}"

# Set up environment
export PATH="$RUNTIME_DIR:$PATH"
export PYTHONPATH="$RUNTIME_DIR:$RUNTIME_DIR/lib/python3/dist-packages:$PYTHONPATH"
export RENPY_BASE="$RUNTIME_DIR"
export SDL_GAMECONTROLLERCONFIG="${SDL_GAMECONTROLLERCONFIG:-}"

# Launch the game
echo -e "${GREEN}Launching Doki Doki Literature Club...${NC}"
"$RUNTIME_DIR/startRENPY" "$GAME_DIR" "$@" || {
    RET=$?
    echo -e "${RED}Game exited with code $RET${NC}"
}

# Cleanup
echo -e "${YELLOW}Cleaning up...${NC}"
sleep 1
sudo umount "$RUNTIME_DIR" 2>/dev/null || true

echo -e "${GREEN}Done${NC}"
