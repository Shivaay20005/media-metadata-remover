<div align="center">

<img src="docs/banner.svg" alt="MetadaMedia — lossless metadata, EXIF, GPS &amp; C2PA AI label remover" width="100%">

# 🛡️ MetadaMedia — Metadata Remover

### Remove Metadata from Photos & Videos — EXIF, GPS, C2PA AI Labels & Watermarks

**See exactly what your files are leaking — then strip it. Losslessly.**

EXIF · GPS · XMP · IPTC · ICC · **C2PA Content Credentials** · AI generation parameters

[![Live Demo](https://img.shields.io/badge/🚀_Live-Demo-00d4ff?style=for-the-badge)](https://shivaay20005.github.io/media-metadata-remover/)
[![License: MIT](https://img.shields.io/badge/License-MIT-ff2ea6?style=for-the-badge)](LICENSE)
[![100% Client-Side](https://img.shields.io/badge/100%25-Client--Side-0891b2?style=for-the-badge)](#-privacy-by-design)
[![No Upload](https://img.shields.io/badge/No_Upload-No_Account-0e7490?style=for-the-badge)](#-privacy-by-design)
[![Single File](https://img.shields.io/badge/Single_File-Zero_Dependencies-155e75?style=for-the-badge)](#-install)

**[▶ Try it live](https://shivaay20005.github.io/media-metadata-remover/)** — hosted on GitHub Pages, no install, no account, files never leave your device.

</div>

---

## 🤔 Why MetadaMedia?

Every photo and video carries hidden baggage:

- 📍 **GPS coordinates** of where you live, work, and travel
- 📱 **Device fingerprints** — phone/camera model, software versions, timestamps
- 🤖 **AI labels** — C2PA Content Credentials, IPTC `trainedAlgorithmicMedia`, and even the **prompt & seed** used to generate the image
- ✏️ **Editing history** — XMP trails from every app that touched the file

**MetadaMedia** (`media-metadata-remover`) runs **100% locally in your browser** (`index.html`) or **offline on your machine** (`metadamedia.py`). Cleaning is **lossless** — no re-encoding, original quality untouched — with zero uploads, zero tracking, and zero accounts.

## ✨ Features

- 🔍 **Deep metadata inspector** — EXIF, GPS, XMP, IPTC, ICC, plus dedicated **AI-label detection**: C2PA (JUMBF / `caBX` / UUID box), IPTC DigitalSourceType, and AI prompts/seeds/models hiding in PNG chunks & EXIF UserComment.
- 🖼️ **Lossless photo cleaning** — metadata segments/chunks are cut directly from the binary structure. Zero quality loss.
- 🎬 **Lossless video cleaning** — MP4/MOV metadata boxes (`udta`, `meta`, `uuid`/C2PA, `©too`) removed with **`stco`/`co64` chunk-offset recalculation**, so the video keeps playing perfectly. No re-encode.
- 💧 **Visible watermark remover** — select a region → blur / pixelate, heal/clone brush, crop, undo/redo, zoom (photos); region blur during re-encode (videos).
- 📦 **Batch processing** — drag & drop many files at once, clean all, download all.
- ✅ **Post-clean verification** — every result is re-scanned and reported clean (or what's left), with before/after file sizes.
- ⌨️ **Terminal CLI** — `metadamedia scan` / `metadamedia clean` for scripting and batch jobs, headless-friendly (no GUI/display needed), meaningful exit codes.
- 🔒 **100% client-side** — no server, no upload, no account, no tracking. Works offline.

## 📁 Supported formats

| Type | Formats | Lossless cleaning |
|---|---|---|
| Photos | JPG · PNG · WebP · HEIC* | ✅ binary segment/chunk stripping |
| Videos | MP4 · MOV · M4V | ✅ container box stripping + offset recalculation |
| Videos | WebM · MKV | 🔄 re-encode mode (metadata dropped entirely) |

<sub>*HEIC depends on browser decode support. Desktop edition handles the same core formats offline.</sub>

## ⚙️ How it works

MetadaMedia parses the **binary structure** of each file and removes only the metadata containers — the image/video data itself is never touched:

- **JPEG** — strips `APP1` (EXIF/XMP), `APP2` (ICC), `APP11` (JUMBF/C2PA), `APP13` (IPTC), `COM`
- **PNG** — strips `tEXt`, `iTXt`, `zTXt`, `eXIf`, `iCCP`, `caBX` (C2PA), `tIME`
- **WebP** — strips `EXIF`, `XMP `, `ICCP`, `C2PA`/`JUMB` RIFF chunks + fixes VP8X flags
- **MP4/MOV** — strips `moov/udta`, `moov/meta`, `uuid` (C2PA), `trak/udta`, `©too`, then **recalculates `stco`/`co64` chunk offsets** so playback stays intact

A canvas re-encode mode is also available when you want *everything* gone, at the cost of re-compression.

## 📥 Install

### Web edition (zero install)

Open the **[live GitHub Pages site](https://shivaay20005.github.io/media-metadata-remover/)** or download `index.html` and open it in any modern browser. One file, zero dependencies, works completely offline.

- **GitHub Pages:** `.github/workflows/pages.yml` automatically deploys on every push to `main`.
- **Vercel:** Ready out-of-the-box via [`vercel.json`](vercel.json) — import `Shivaay20005/media-metadata-remover` on [vercel.com/new](https://vercel.com/new) and click **Deploy** (zero config needed).

### Terminal (CLI + desktop)

```bash
git clone https://github.com/shivaay20005/media-metadata-remover.git
cd media-metadata-remover
./install.sh          # installs `metadamedia` into ~/.local/bin (no sudo)
# …or run directly:
python3 metadamedia.py --help
```

Or via one-line installer:

```bash
curl -fsSL https://raw.githubusercontent.com/shivaay20005/media-metadata-remover/main/install.sh | sh
```

## ⌨️ CLI usage

```bash
# Inspect metadata & AI labels (read-only)
metadamedia scan photo.jpg video.mp4

# Strip metadata losslessly → photo_cleaned.jpg, video_cleaned.mp4
metadamedia clean photo.jpg video.mp4

# Write cleaned files to a folder
metadamedia clean *.jpg -o cleaned/

metadamedia --version
metadamedia            # no arguments → desktop GUI (needs Tkinter + display)
```

Example:

```console
$ metadamedia scan video.mp4
video.mp4  [video/mp4, 5.84 MB]
  C2PA · uuid (d8fec3d61b0e483c92975828877ec481): C2PA Content Credentials (6236 bytes) [AI]
  AI LABEL FINDINGS:
    ⚠ C2PA Content Credentials (UUID box d8fec3d61b0e483c92975828877ec481) detected.
  → AI label detected

$ metadamedia clean video.mp4
video.mp4 → video_cleaned.mp4
  5.84 MB → 5.84 MB (-6,236 bytes)
  removed: Box uuid
  re-scan: ✓ clean (no metadata, no AI label)
```

**Exit codes** (script-friendly):
- `scan`: `0` = no AI label, `2` = AI label detected, `1` = error
- `clean`: `0` = all files cleaned, `1` = at least one failure

Original files are never modified. The CLI cleans JPG/PNG/WebP/MP4/MOV losslessly; WebM/MKV/HEIC use the GUI/web re-encode mode.

**Desktop GUI extras:** `metadamedia` with no arguments requires Tkinter (`python3-tk` on Linux). Optional extras for the visual watermark editor and video re-encode: `pip install pillow opencv-python`.

## 🧪 Running tests

```bash
python3 tests/test_core.py
```

## 🔒 Privacy by design

- Files are processed **in your browser's memory** (web) or **on your machine** (desktop/CLI)
- No uploads, no analytics, no accounts, no cookies
- The web edition is a **single HTML file** with zero external network requests

## ⚠️ Honest limitations

- **Invisible watermarks cannot be removed.** SynthID and similar pixel-level steganography live *in the image itself*, not in metadata — no metadata tool can strip them.
- **Removing metadata/C2PA does not guarantee freedom from AI labels.** Platforms like TikTok, YouTube, and Meta also run internal content detection beyond file metadata. Your obligation to label realistic AI-generated content under platform rules and applicable law remains yours.
- Lossless video cleaning covers ISO-BMFF (MP4/MOV/M4V); WebM/MKV use re-encode mode. Very large files are bounded by browser memory.

## 🤝 Contributing

- Maintained by **Shivaay** ([@shivaay20005](https://github.com/shivaay20005)) — made with ♥️
- Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 License

[MIT](LICENSE) — free to use, modify, and share.

---

<div align="center">

**Made by Shivaay with ♥️** · [`@shivaay20005`](https://github.com/shivaay20005)

</div>
