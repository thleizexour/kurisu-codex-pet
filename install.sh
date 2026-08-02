#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SOURCE_DIR="$SCRIPT_DIR/pet/kurisu-makise-v4"
CODEX_ROOT="${CODEX_HOME:-$HOME/.codex}"
TARGET_DIR="$CODEX_ROOT/pets/kurisu-makise-v4"

if [ ! -f "$SOURCE_DIR/pet.json" ] || [ ! -f "$SOURCE_DIR/spritesheet.webp" ]; then
  echo "Pet package is incomplete: $SOURCE_DIR" >&2
  exit 1
fi

if [ -d "$TARGET_DIR" ]; then
  BACKUP_DIR="$CODEX_ROOT/pets-backups/kurisu-makise-v4-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$BACKUP_DIR"
  cp -Rp "$TARGET_DIR/." "$BACKUP_DIR/"
  echo "Backed up the existing pet to: $BACKUP_DIR"
fi

mkdir -p "$TARGET_DIR"
cp -Rp "$SOURCE_DIR/." "$TARGET_DIR/"

echo "Installed Makise Kurisu Codex pet to: $TARGET_DIR"
echo "Restart Codex to load the new spritesheet."
