#!/bin/bash

# === Customize these paths ===
SOURCE_VIP_FOLDER="/path/to/VIP-folder"           # Update to actual VIP folder location
TARGET_PROJECT_FOLDER="/path/to/understand-project" # Update to your understand-project repo location

# === Functions ===
function check_file_exists() {
  if [ ! -f "$1" ]; then
    echo "File not found: $1"
    exit 1
  fi
}

# === Checks ===
if [ ! -d "$SOURCE_VIP_FOLDER" ]; then
  echo "Source folder not found: $SOURCE_VIP_FOLDER"
  exit 1
fi
if [ ! -d "$TARGET_PROJECT_FOLDER" ]; then
  echo "Target repo not found: $TARGET_PROJECT_FOLDER"
  exit 1
fi

# === Check and Copy APPLY_TO_MAIN_SITE.md ===
SOURCE_APPLY="$SOURCE_VIP_FOLDER/APPLY_TO_MAIN_SITE.md"
check_file_exists "$SOURCE_APPLY"
cp "$SOURCE_APPLY" "$TARGET_PROJECT_FOLDER/"
echo "[✓] Copied APPLY_TO_MAIN_SITE.md"

# === Ask about env.main-site.example ===
SOURCE_ENV="$SOURCE_VIP_FOLDER/env.main-site.example"
read -p "Do you want to copy env.main-site.example? (y/N): " COPYENV
if [[ "$COPYENV" =~ ^[Yy] ]]; then
  check_file_exists "$SOURCE_ENV"
  cp "$SOURCE_ENV" "$TARGET_PROJECT_FOLDER/"
  echo "[✓] Copied env.main-site.example"
else
  echo "[skipped] env.main-site.example"
fi

# === Optionally copy .env for local development ===
read -p "Do you also want to create .env for local dev (never committed)? (y/N): " COPYLOCALENV
if [[ "$COPYLOCALENV" =~ ^[Yy] && "$COPYENV" =~ ^[Yy] ]]; then
  cp "$SOURCE_ENV" "$TARGET_PROJECT_FOLDER/.env"
  echo "[✓] Created .env for local dev (remember to fill real values)"
  echo "Make sure .env is listed in .gitignore (never commit real secrets!)"
fi

# === Git commit/push ===
cd "$TARGET_PROJECT_FOLDER" || exit 1

# Check if this is a git repository
if [ ! -d ".git" ]; then
  echo "Warning: Target folder is not a git repository. Skipping git operations."
  echo "Files have been copied successfully."
  exit 0
fi

# Build commit message based on what was copied
COMMIT_MSG="Apply to main site: APPLY_TO_MAIN_SITE.md"
git add APPLY_TO_MAIN_SITE.md
if [[ "$COPYENV" =~ ^[Yy] ]]; then
  git add env.main-site.example
  COMMIT_MSG="Apply to main site: APPLY_TO_MAIN_SITE.md and env.main-site.example"
fi

git commit -m "$COMMIT_MSG"

# Ask for confirmation before pushing
read -p "Do you want to push changes to remote repository? (y/N): " DOPUSH
if [[ "$DOPUSH" =~ ^[Yy] ]]; then
  if git push; then
    echo "[✓] Changes pushed successfully"
  else
    echo "[!] Push failed. You may need to push manually later."
    exit 1
  fi
else
  echo "[skipped] Git push. You can push manually later with: git push"
fi

echo "All done! Files copied and committed to understand-project."

# === End ===
