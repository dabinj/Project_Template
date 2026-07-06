#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash scripts/init_project.sh PROJECT_NAME [paper|review]"
  echo
  echo "Examples:"
  echo "  bash scripts/init_project.sh ASD_WGS"
  echo "  bash scripts/init_project.sh Microbiome_Review review"
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 1
fi

PROJECT_NAME="$1"
PROJECT_TYPE="${2:-paper}"

case "$PROJECT_TYPE" in
  paper)
    TARGET_FOLDER="paper_${PROJECT_NAME}"
    ;;
  review)
    TARGET_FOLDER="review_${PROJECT_NAME}"
    ;;
  *)
    echo "Error: project type must be 'paper' or 'review'." >&2
    usage
    exit 1
    ;;
esac

if [[ ! "$PROJECT_NAME" =~ ^[A-Za-z0-9][A-Za-z0-9_-]*$ ]]; then
  echo "Error: PROJECT_NAME must use only letters, numbers, underscores, or hyphens, and must not start with a symbol." >&2
  exit 1
fi

if [[ -d "$TARGET_FOLDER" ]]; then
  echo "Error: target folder already exists: $TARGET_FOLDER" >&2
  exit 1
fi

if [[ -d "paper_PROJECT_NAME" ]]; then
  mv "paper_PROJECT_NAME" "$TARGET_FOLDER"
else
  echo "Warning: paper_PROJECT_NAME folder was not found; skipping folder rename." >&2
fi

export PROJECT_NAME TARGET_FOLDER

while IFS= read -r -d '' file; do
  [[ "$file" == "./.git/"* ]] && continue
  [[ "$file" == "./scripts/init_project.sh" ]] && continue
  grep -Iq . "$file" || continue
  grep -qE 'paper_PROJECT_NAME|PROJECT_NAME' "$file" || continue
  perl -pi -e 's/paper_PROJECT_NAME/$ENV{TARGET_FOLDER}/g; s/PROJECT_NAME/$ENV{PROJECT_NAME}/g' "$file"
done < <(find . -type f -print0)

echo "Initialized project:"
echo "  name: $PROJECT_NAME"
echo "  type: $PROJECT_TYPE"
echo "  folder: $TARGET_FOLDER"
echo
echo "Next steps:"
echo "  1. Review START_CHECKLIST.md"
echo "  2. Update docs/project_brief.md"
echo "  3. Start TableS1 and the first two main figure plans"
