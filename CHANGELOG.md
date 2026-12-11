# Changelog

All notable changes to this project are documented here. Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.2.0] - 2026-12-11

### Added

- Four ABF files under `test/` for workflow validation, with SHA-256 checksums in `test/README.md`.
- Bundled `abfload` under `third_party/abfload/` (BSD 2-Clause, unmodified upstream copy) so ABF files can be read without a separate download; README now documents the added path and third-party license.

### Changed

- Renamed the app class and source file from `YlanNanopore` to `YlabNanopore`; updated documentation accordingly.

## [0.1.0] - 2026-12-11

### Added

- MATLAB App Designer application `YlabNanopore`: multi-format import (ABF/XLS/XLSX/CSV), low-pass filtering, three baseline methods, four detection modes, event waveform visualization, statistics, and Excel/MAT/PNG export.
- README with installation, usage workflow, data format, and output description.
- MIT license, contribution guide, MATLAB `.gitignore`, and minimal CSV example.
