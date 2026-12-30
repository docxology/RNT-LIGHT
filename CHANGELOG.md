# Changelog

All notable changes to `RNT-LIGHT` are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Keep the pinned Pyright version check reproducible when a newer release
  appears on PyPI. Analyzer warnings and version mismatches still fail the gate.

## [0.1.0] - 2026-12-26

### Added

- Repository-standard documentation tree (`docs/`, `docs/manuscript/`,
  `docs/api/`, `docs/guides/`), rewrite of manuscript sources around the
  proved star center-compliance reduction and executable validation evidence.
- `CITATION.cff`, `CHANGELOG.md`, `CONTRIBUTING.md`, `AGENTS.md`,
  `codemeta.json`, `compliance_profile.yaml`, `pyproject.toml`, and `run.sh`.
- Lightweight deterministic Python/reference validation workflow
  (`.github/workflows/python-reference.yml`) alongside the full Lean release
  gate workflow.
- Repository-standard compliance checks and manuscript-source validation.
