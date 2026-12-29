#!/usr/bin/env bash

set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

remove_matches() {
    local description="$1"
    local type="$2"
    local name="$3"
    local path

    while IFS= read -r -d '' path; do
        printf 'Removing %s: %s\n' "$description" "$path"
        if [[ "$type" == "d" ]]; then
            rm -rf -- "$path"
        else
            rm -f -- "$path"
        fi
    done < <(find "$repo_dir" -path '*/tofu/*' -type "$type" -name "$name" -prune -print0)
}

remove_matches "Terraform cache directory" "d" ".terraform"
remove_matches "generated Terraform file" "f" "*.generated.tf"

if find "$repo_dir" -path '*/tofu/*' \
    \( -type d -name .terraform -o -type f -name '*.generated.tf' \) \
    -print -quit | grep -q .; then
    echo "Cleanup verification failed: matching files or directories remain." >&2
    exit 1
fi

echo "OpenTofu cleanup complete."
