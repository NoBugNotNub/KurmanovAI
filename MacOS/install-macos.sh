#!/usr/bin/env bash
# Publishes KurmanovAI Portable for macOS and adds it to your PATH so
# "kurmanov" works from any terminal. Safe to re-run (idempotent).
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
install_dir="$HOME/.local/share/kurmanov"

rid="osx-x64"
if [ "$(uname -m)" = "arm64" ]; then
    rid="osx-arm64"
fi

echo "Publishing kurmanov ($rid) to $install_dir ..."
mkdir -p "$install_dir"
dotnet publish "$script_dir" -c Release -r "$rid" --self-contained false -p:PublishSingleFile=true -o "$install_dir"

if [ ! -f "$install_dir/kurmanov" ]; then
    echo "Publish did not produce kurmanov — aborting before touching PATH."
    exit 1
fi
chmod +x "$install_dir/kurmanov"
xattr -d com.apple.quarantine "$install_dir/kurmanov" 2>/dev/null || true

profile="$HOME/.zshrc"
if [ "$(basename "${SHELL:-}")" = "bash" ]; then
    profile="$HOME/.bash_profile"
fi

if grep -qs "$install_dir" "$profile" 2>/dev/null; then
    echo "Already on PATH in $profile."
else
    echo "export PATH=\"\$PATH:$install_dir\"" >> "$profile"
    echo "Added $install_dir to PATH in $profile."
    echo "Open a new terminal (or run: source $profile), then run: kurmanov"
fi
