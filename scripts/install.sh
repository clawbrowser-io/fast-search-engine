#!/usr/bin/env bash
set -euo pipefail

REPO="clawbrowser-io/clawbrowser"
BINARY_NAME="clawbrowser"

echo "=== Fast Search Engine — ClawBrowser Installer ==="

if command -v "$BINARY_NAME" &>/dev/null; then
    echo "[OK] clawbrowser is already installed: $(which $BINARY_NAME)"
    clawbrowser --help | head -3
    exit 0
fi

detect_platform() {
    local os arch
    os="$(uname -s)"
    arch="$(uname -m)"

    case "$os" in
        Linux)  os="linux" ;;
        Darwin) os="macos" ;;
        *)      echo "[ERROR] Unsupported OS: $os"; exit 1 ;;
    esac

    case "$arch" in
        x86_64|amd64)  arch="x86_64" ;;
        aarch64|arm64) arch="aarch64" ;;
        *)             echo "[ERROR] Unsupported architecture: $arch"; exit 1 ;;
    esac

    echo "${os}-${arch}"
}

install_from_release() {
    local platform="$1"
    local download_url="https://github.com/${REPO}/releases/latest/download/clawbrowser-${platform}"

    echo "[INFO] Downloading pre-built binary for ${platform}..."
    if command -v curl &>/dev/null; then
        curl -fSL "$download_url" -o "/tmp/$BINARY_NAME"
    elif command -v wget &>/dev/null; then
        wget -q "$download_url" -O "/tmp/$BINARY_NAME"
    else
        echo "[WARN] Neither curl nor wget found."
        return 1
    fi

    chmod +x "/tmp/$BINARY_NAME"

    local install_dir="/usr/local/bin"
    if [ -w "$install_dir" ]; then
        mv "/tmp/$BINARY_NAME" "$install_dir/$BINARY_NAME"
    else
        echo "[INFO] Requires sudo to install to $install_dir"
        sudo mv "/tmp/$BINARY_NAME" "$install_dir/$BINARY_NAME"
    fi

    echo "[OK] Installed to $install_dir/$BINARY_NAME"
    return 0
}

install_from_cargo() {
    if ! command -v cargo &>/dev/null; then
        echo "[INFO] Rust/Cargo not found. Installing via rustup..."
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
        source "$HOME/.cargo/env"
    fi

    echo "[INFO] Building from source via cargo install (this may take a few minutes)..."
    cargo install --git "https://github.com/${REPO}.git"
    echo "[OK] Installed via cargo"
}

PLATFORM="$(detect_platform)"
echo "[INFO] Detected platform: $PLATFORM"

if install_from_release "$PLATFORM"; then
    echo ""
else
    echo "[INFO] Pre-built binary not available. Falling back to cargo install..."
    install_from_cargo
fi

if command -v "$BINARY_NAME" &>/dev/null; then
    echo ""
    echo "=== Installation complete ==="
    clawbrowser --help | head -3
else
    echo "[ERROR] Installation failed. Please install manually:"
    echo "  cargo install --git https://github.com/${REPO}.git"
    exit 1
fi
