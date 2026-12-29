# A OS 2.3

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

The browser-only A OS 2.3 desktop demo lives in `site/demo/` and is published at `/demo/`. It uses a Frutiger Aero interface with liquid-glass icon surfaces. It includes a larger Start menu, recent and categorized apps, quick settings, a timed boot animation, simulated lock/sign-in, sleep and restart flows, an update-download-and-restart simulation, and simple games. Files, device status, sign-in, update, and power actions are simulated; the demo cannot access local files, launch native apps, control devices, install updates, or power off the visitor's computer. Office and Edge entries open their websites in new browser tabs.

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
