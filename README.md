# Stewardship & Ethics Research

A companion research infrastructure repository for the Stewardship & Ethics knowledge series.

This repository supports structured research on ethical concepts, stewardship frameworks, moral traditions, environmental ethics, intergenerational justice, institutional responsibility, fiduciary duties, public trust, safeguards, climate ethics, biodiversity ethics, technology ethics, article-roadmap planning, source hierarchy, citation workflows, and SQL-backed mapping of stewardship principles across sustainable systems.

It is designed as a clean scholarly infrastructure repository, not a full-stack application. SQL is the backbone. CSV files provide maintainable reference data. Python is used only for lightweight exports, audits, and article-roadmap maintenance.

## Quick Start with SQLite

```bash
sqlite3 stewardship_ethics.db < sql/schema.sql
sqlite3 stewardship_ethics.db < sql/seed_stewardship_ethics.sql
sqlite3 stewardship_ethics.db < sql/views.sql

python3 python/export_article_roadmap.py --db stewardship_ethics.db --output outputs/article-roadmap.md
python3 python/source_audit.py --data-dir data --output outputs/source-audit.md
```

## Repository Structure

- `articles/stewardship-ethics/` — Article planning notes and pillar support
- `data/` — CSV metadata for domains, articles, concepts, frameworks, and sources
- `docs/` — Methodology, source hierarchy, citation style, article template, and licensing notes
- `sql/` — Schema, seed data, and research views
- `python/` — Lightweight export and audit utilities
- `notebooks/` — Optional exploratory notebooks
- `outputs/` — Generated roadmaps and audits

## License

Code, SQL, and repository infrastructure are released under the MIT License. Original documentation and metadata are covered by `CONTENT_LICENSE.md`.
