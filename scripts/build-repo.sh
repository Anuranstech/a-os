#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
repo="$root/repo"

for tool in dpkg-deb dpkg-scanpackages apt-ftparchive gzip; do
  command -v "$tool" >/dev/null || {
    echo "$tool is required; install dpkg-dev and apt-utils on Ubuntu or Debian." >&2
    exit 1
  }
done

mkdir -p "$repo/pool/main" "$repo/dists/stable/main/binary-amd64"
rm -f "$repo"/pool/main/*.deb
install -Dm644 "$root/site/index.html" "$repo/index.html"

for package_dir in "$root"/pkg/*; do
  [[ -f "$package_dir/DEBIAN/control" ]] || continue
  echo "==> Building $(basename "$package_dir")"
  temporary_deb="$repo/pool/main/$(basename "$package_dir").deb"
  dpkg-deb --build --root-owner-group "$package_dir" "$temporary_deb"
  package="$(dpkg-deb -f "$temporary_deb" Package)"
  version="$(dpkg-deb -f "$temporary_deb" Version)"
  arch="$(dpkg-deb -f "$temporary_deb" Architecture)"
  [[ "$arch" == amd64 ]] || {
    echo "Unsupported package architecture '$arch' in $package_dir (expected amd64)." >&2
    exit 1
  }
  mv "$temporary_deb" "$repo/pool/main/${package}_${version}_${arch}.deb"
done

if ! compgen -G "$repo/pool/main/*.deb" >/dev/null; then
  echo "No Debian packages were built." >&2
  exit 1
fi

cd "$repo"
index="dists/stable/main/binary-amd64/Packages"
dpkg-scanpackages --arch amd64 pool /dev/null > "$index"
gzip -n -9 -c "$index" > "${index}.gz"

release_file="$repo/dists/stable/Release"
release_tmp="$repo/.Release.tmp"
rm -f "$release_file"

{
  printf 'Origin: A OS\n'
  printf 'Label: A OS\n'
  printf 'Suite: stable\n'
  printf 'Codename: stable\n'
  printf 'Architectures: amd64\n'
  printf 'Components: main\n'
  printf 'Description: A OS Ubuntu-based package repository\n'
  apt-ftparchive release dists/stable
} > "$release_tmp"
mv "$release_tmp" "$release_file"

echo "APT repository built at $repo"
