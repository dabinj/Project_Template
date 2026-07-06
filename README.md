# PROJECT_NAME

Research project template for analysis-driven manuscript work.

This repository separates the working analysis space from the paper submission space. The goal is to keep raw data, exploratory outputs, manuscript-ready figures, supplementary tables, and reproducible scripts in predictable locations from day one.

## Start A New Project

After creating a new repository from this template, run:

```bash
bash scripts/init_project.sh PROJECT_NAME
```

For a review project:

```bash
bash scripts/init_project.sh PROJECT_NAME review
```

This renames the placeholder paper folder to a project-specific `paper_*` or `review_*` folder and updates template placeholders in text files.

## Repository Layout

```text
.
├── AGENTS.md
├── PROJECT_RULES.md
├── START_CHECKLIST.md
├── docs/
├── paper_PROJECT_NAME/
├── scripts/
└── working/
```

## Core Rule

Keep `working/` and `paper_PROJECT_NAME/` separate.

- `working/`: raw data, exploratory analysis, intermediate files, failed attempts, temporary outputs.
- `paper_PROJECT_NAME/`: current manuscript-ready figures, supplementary figures, supplementary tables, summary data, and scripts that regenerate submitted outputs.

Do not put large raw data or exploratory clutter in the paper folder.
