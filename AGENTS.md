# Codex Project Instructions

When working in this repository, follow `PROJECT_RULES.md` and `START_CHECKLIST.md`.

## Default Behavior

- Keep analysis work in `working/`.
- Keep manuscript-ready outputs in `paper_PROJECT_NAME/` or `review_PROJECT_NAME/`.
- Do not place raw data, large binaries, or exploratory clutter in the paper folder.
- Do not create filenames containing `final`.
- Prefer reproducible scripts over manual-only outputs.
- When adding a new figure or table, also add or update the corresponding script in the paper folder's `Scripts/` directory.

## New Project Setup

For a new paper project, run:

```bash
bash scripts/init_project.sh PROJECT_NAME
```

For a review project, run:

```bash
bash scripts/init_project.sh PROJECT_NAME review
```

After initialization, use the project-specific folder name in all documentation and scripts.

## Editing Discipline

- Keep edits scoped to the requested project setup or analysis task.
- Do not move old official versions unless explicitly versioning a new file.
- Do not delete user data or generated analysis outputs without explicit confirmation.
- Update checklist and planning docs when project setup decisions change.

