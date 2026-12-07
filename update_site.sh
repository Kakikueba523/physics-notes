#!/usr/bin/env bash
set -euo pipefail

SRC="$HOME/research/tex/quantum_scattering_note/out/main.pdf"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$REPO_DIR/pdf/quantum_scattering_note.pdf"

if [ ! -f "$SRC" ]; then
  echo "PDF not found: $SRC"
  exit 1
fi

mkdir -p "$REPO_DIR/pdf"
cp "$SRC" "$DEST"

cd "$REPO_DIR"

git add pdf/quantum_scattering_note.pdf

if git diff --cached --quiet; then
  echo "No changes to publish."
  exit 0
fi

git commit -m "Update quantum scattering note"
git push

echo "Published:"
echo "https://Kakikueba523.github.io/physics-notes/pdf/quantum_scattering_note.pdf"
