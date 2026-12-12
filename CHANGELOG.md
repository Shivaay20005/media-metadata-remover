# Changelog

All notable changes to MetadaMedia (`media-metadata-remover`) are documented here.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-12

### Added

- **MetadaMedia release** (`media-metadata-remover`): initial self-contained release of the lossless metadata, AI-label & watermark remover.
- **GitHub Pages workflow** (`.github/workflows/pages.yml`): automatic static web deployment on push to `main`.
- **Web edition** (`index.html`, single file, zero dependencies, 100% client-side): drag & drop batch upload, deep metadata inspector with AI-label detection (C2PA JUMBF/`caBX`/UUID, IPTC DigitalSourceType, AI prompt/seed parameters), lossless photo cleaning (JPEG/PNG/WebP binary segment/chunk stripping), lossless MP4/MOV cleaning with `stco`/`co64` offset recalculation, visible-watermark remover (blur/pixelate/heal/crop), post-clean re-scan verification, and neon cyberpunk UI.
- **Desktop & CLI edition** (`metadamedia.py`): Tkinter GUI + headless CLI (`metadamedia scan <file...>`, `metadamedia clean <file...> [-o DIR]`, `metadamedia --version`). Core runs on Python 3 standard library only; Pillow/OpenCV optional for watermark editing and WebM/MKV re-encode.
- **Installer** (`install.sh`): POSIX `sh`, no sudo, installs `metadamedia` to `~/.local/bin`.
- **CI** (`.github/workflows/test.yml`): Python syntax check, `tests/test_core.py`, `sh -n install.sh`, and `node --check` on extracted web JS.
