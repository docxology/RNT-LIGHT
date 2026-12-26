# Manuscript rendering

Manuscript sources live in `docs/manuscript/`:

- `config.yaml` — paper metadata (`paper.title`, `paper.version`, `authors`, `files`)
- `references.bib` — bibliography
- sections listed in `files`
- `figures/` — figure assets or registry

The manuscript records the repository's formal surface and evidence boundaries.
Validate that every listed section exists, is non-empty, and has no unresolved
placeholders. Rendered outputs belong under ignored `output/` and are
regenerable from the tracked sources with `scripts/render_manuscript.py` from
the docxology template toolchain.
