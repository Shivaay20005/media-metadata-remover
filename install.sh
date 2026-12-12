#!/bin/sh
# MetadaMedia installer — https://github.com/shivaay20005/media-metadata-remover
#
# Installs the `metadamedia` command (single-file Python, stdlib only for the
# CLI) into ~/.local/bin. No sudo, no dependencies, idempotent: re-running
# simply updates to the latest version.
#
#   curl -fsSL https://raw.githubusercontent.com/shivaay20005/media-metadata-remover/main/install.sh | sh
#
# Or clone the repository and run `./install.sh` locally.
# Override the install location with METADAMEDIA_INSTALL_DIR=/some/dir.

set -eu

REPO_RAW="https://raw.githubusercontent.com/shivaay20005/media-metadata-remover/main"
INSTALL_DIR="${METADAMEDIA_INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/metadamedia"

# --- prerequisites -----------------------------------------------------------
if ! command -v python3 >/dev/null 2>&1; then
    echo "error: python3 not found. Install Python 3 first (https://www.python.org/downloads/)." >&2
    exit 1
fi

mkdir -p "$INSTALL_DIR"

# --- obtain metadamedia.py ----------------------------------------------------
# Local mode: running from inside a clone (script dir or cwd has metadamedia.py).
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || echo "")
LOCAL_SRC=""
if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/metadamedia.py" ]; then
    LOCAL_SRC="$SCRIPT_DIR/metadamedia.py"
elif [ -f "./metadamedia.py" ]; then
    LOCAL_SRC="./metadamedia.py"
fi

TMP_FILE=$(mktemp "${TMPDIR:-/tmp}/metadamedia.XXXXXX")
trap 'rm -f "$TMP_FILE"' EXIT INT TERM

if [ -n "$LOCAL_SRC" ]; then
    echo "Installing MetadaMedia from local file: $LOCAL_SRC"
    cp "$LOCAL_SRC" "$TMP_FILE"
else
    echo "Downloading MetadaMedia from $REPO_RAW/metadamedia.py ..."
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$REPO_RAW/metadamedia.py" -o "$TMP_FILE"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$TMP_FILE" "$REPO_RAW/metadamedia.py"
    else
        echo "error: need curl or wget to download MetadaMedia." >&2
        exit 1
    fi
fi

# Sanity check: refuse to install something that isn't MetadaMedia.
if ! grep -q "MetadaMedia" "$TMP_FILE" || ! head -1 "$TMP_FILE" | grep -q "python3"; then
    echo "error: downloaded file does not look like metadamedia.py — aborting." >&2
    exit 1
fi

# --- install -----------------------------------------------------------------
mv "$TMP_FILE" "$TARGET"
trap - EXIT INT TERM
chmod +x "$TARGET"

VERSION=$("$TARGET" --version 2>/dev/null || echo "metadamedia (version check failed)")
echo "✓ Installed: $TARGET"
echo "  $VERSION"

# --- PATH check --------------------------------------------------------------
case ":$PATH:" in
    *":$INSTALL_DIR:"*)
        echo ""
        echo "Try it:"
        echo "  metadamedia scan photo.jpg video.mp4"
        echo "  metadamedia clean photo.jpg"
        echo "  metadamedia            # desktop GUI (needs Tkinter + display)"
        ;;
    *)
        echo ""
        echo "⚠ $INSTALL_DIR is not in your PATH yet. Add it:"
        echo ""
        echo "  echo 'export PATH=\"$INSTALL_DIR:\$PATH\"' >> ~/.bashrc   # bash"
        echo "  echo 'export PATH=\"$INSTALL_DIR:\$PATH\"' >> ~/.zshrc    # zsh"
        echo ""
        echo "Then restart your terminal (or run: export PATH=\"$INSTALL_DIR:\$PATH\")"
        echo "and try:  metadamedia --help"
        ;;
esac
