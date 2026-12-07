#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$HOME/research/tex/quantum_scattering_note/out"
CARBON_SRC="$HOME/research/tex/fusion/carbon/out/main.pdf"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="$REPO_DIR/pdf"

cd "$REPO_DIR"

# First sync changes made on GitHub.
git pull --rebase origin main

if [ ! -f "$SRC_DIR/main.pdf" ]; then
  echo "Full PDF not found: $SRC_DIR/main.pdf"
  exit 1
fi

if [ ! -f "$CARBON_SRC" ]; then
  echo "Carbon fusion PDF not found: $CARBON_SRC"
  exit 1
fi

if [ ! -d "$SRC_DIR/chapters" ]; then
  echo "Chapter PDF directory not found: $SRC_DIR/chapters"
  echo "Run ./build_chapters.sh first."
  exit 1
fi

mkdir -p "$DEST_DIR/chapters"

cp "$SRC_DIR/main.pdf" "$DEST_DIR/quantum_scattering_note.pdf"
cp "$CARBON_SRC" "$DEST_DIR/carbon_fusion.pdf"
cp "$SRC_DIR"/chapters/*.pdf "$DEST_DIR/chapters/"

git add pdf/

if git diff --cached --quiet; then
  echo "No changes to publish."
  exit 0
fi

git commit -m "Update quantum scattering notes"
git push

echo "Published:"
echo "https://Kakikueba523.github.io/physics-notes/"
