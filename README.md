# A OS 1.0

A focused Arch Linux package repository for the A OS distribution.

## Repository contents

- `pkg/a-os-base`: base system package group for A OS
- `pkg/a-os-release`: distribution identification files
- `pkg/a-os-welcome`: a small command that displays A OS system information

## Build packages

From Arch Linux or an Arch Linux container:

```sh
sudo pacman -Syu --needed base-devel
./scripts/build-repo.sh
```

The package archives and repository databases are written to `repo/x86_64/`.

## Add the repository

Add this to `/etc/pacman.conf` after building or publishing the repository:

```ini
[a-os]
Server = https://<your-host>/a-os/x86_64
SigLevel = Optional TrustAll
```

Then run:

```sh
sudo pacman -Sy
sudo pacman -S a-os-base
```

The GitHub Actions workflow builds the packages and uploads the repository as an artifact. Add signing and GitHub Release publication separately when those features are needed.
