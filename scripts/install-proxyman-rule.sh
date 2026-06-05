#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_script="$repo_root/proxyman/dev-jfjf-rewrite.js"
target_script="${PROXYMAN_SCRIPT_PATH:-$HOME/Library/Application Support/com.proxyman.NSProxy-setapp/scripts/39B443E7.js}"

if [[ ! -f "$source_script" ]]; then
    echo "Missing source script: $source_script" >&2
    exit 1
fi

mkdir -p "$(dirname "$target_script")"

if [[ -L "$target_script" ]]; then
    current_target="$(readlink "$target_script")"
    if [[ "$current_target" == "$source_script" ]]; then
        echo "Proxyman script already linked: $target_script -> $source_script"
        exit 0
    fi

    echo "Replacing existing symlink: $target_script -> $current_target"
    rm "$target_script"
elif [[ -e "$target_script" ]]; then
    backup_path="$target_script.backup.$(date +%Y%m%d%H%M%S)"
    echo "Backing up existing Proxyman script to: $backup_path"
    mv "$target_script" "$backup_path"
fi

ln -s "$source_script" "$target_script"
echo "Linked Proxyman script: $target_script -> $source_script"
