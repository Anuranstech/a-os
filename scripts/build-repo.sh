#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
repo="$root/repo/x86_64"

command -v makepkg >/dev/null || {
  echo "makepkg is required; run this script in an Arch Linux build environment." >&2
  exit 1
}

mkdir -p "$repo"

for package_dir in "$root"/pkg/*; do
  [[ -f "$package_dir/PKGBUILD" ]] || continue
  echo "==> Building $(basename "$package_dir")"
  (
    cd "$package_dir"
    makepkg --clean --syncdeps --noconfirm --needed
  )
done

find "$root/pkg" -type f -name '*.pkg.tar.zst' -exec cp -f {} "$repo/" \;

cd "$repo"
shopt -s nullglob
packages=(*.pkg.tar.zst)
if (( ${#packages[@]} == 0 )); then
  echo "No packages were built." >&2
  exit 1
fi

repo-add a-os.db.tar.gz "${packages[@]}"
for file in a-os.db a-os.db.tar.gz a-os.files a-os.files.tar.gz; do
  [[ -f "$file" ]] || continue
  echo "$file"
done

echo "Repository built at $repo"
