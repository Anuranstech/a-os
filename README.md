# A OS 1.0

A Ubuntu-based package repository for A OS. It produces standard Debian packages (`.deb`) and an APT repository for 64-bit Ubuntu (`amd64`).

## Repository contents

- `pkg/a-os-base`: metapackage depending on Ubuntu's minimal system and A OS packages
- `pkg/a-os-release`: A OS identification at `/etc/a-os-release`; Ubuntu's `/etc/os-release` is left untouched
- `pkg/a-os-welcome`: a small command that displays A OS system information

## Build packages

On Ubuntu or Debian with `dpkg-dev` and `apt-utils` installed:

```sh
./scripts/build-repo.sh
```

The `.deb` files, APT repository metadata, and a small website homepage are written to `repo/`.

The browser-only A OS 1.5 desktop demo lives in `site/demo/` and is published at `/demo/`. It includes a taskbar Start menu, separate search with a For You games list, fictional sample files, appearance settings, and simple games. Sleep, restart, and shutdown are visual simulations only; the demo cannot access files on or control the visitor's computer.

## Add the repository

Publish the contents of `repo/` on a web server, then add a source entry using its URL:

```text
deb https://<your-host>/a-os stable main
```

Then run:

```sh
sudo apt update
sudo apt install a-os-base
```

The GitHub Actions workflow builds the repository on Ubuntu and uploads it as an artifact. The repository is unsigned: configure APT signing before public distribution. For isolated local testing only, the source can use `[trusted=yes]`; do not use that setting for a public repository.
