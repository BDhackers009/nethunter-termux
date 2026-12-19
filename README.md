# NetHunter Termux

A minimal Kali NetHunter environment for Termux. It runs without root. The installer downloads a verified OCI image for your device architecture and gives you a `kali` command that opens the container.

Built by Mustakim Ahmed Sifat (BDhaCkers009).

## Features

- Runs on non-rooted Android. No custom kernel and no Magisk.
- Small rootfs. The Kali minimal arm64 tarball is about 126 MB. The OCI download is about 240 MB, and the installed environment needs about 1.2 GB free.
- Fast downloads through aria2. The SHA-256 hash is checked before install.
- zsh as the default shell, like Kali. The completion cache is prebuilt, so the shell starts quickly.
- A non-root `kali` user with sudo. Root is still available when you need it.
- aarch64, arm, i686 and x86_64 builds are published in each release.
- The `kali` command works from any directory.

## Requirements

- Termux from F-Droid or the Termux GitHub releases.
- About 1.2 GB of free storage.
- Internet access to GitHub and kali.download.

## Install

Update Termux first:

```sh
pkg update -y && pkg upgrade -y
```

Run the installer:

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/BDhackers009/nethunter-termux/main/installer.sh)"
```

Or download the script and run it:

```sh
curl -fsSL https://raw.githubusercontent.com/BDhackers009/nethunter-termux/main/installer.sh -o nethunter_install.sh
bash nethunter_install.sh
```

The installer installs python, proot, git, aria2 and ncurses-utils if they are missing. It clones the proot-distro fork to `~/proot-distro-nh`, fetches the OCI tarball for your architecture from the latest release, checks it against `SHA256SUMS`, installs it as `kali`, and creates the `kali` launcher. It asks before removing an existing container and never removes one on its own.

## Use

Open the non-root `kali` user:

```sh
kali
```

Open root instead:

```sh
kali -u root
```

Update packages inside the container:

```sh
sudo apt update && sudo apt upgrade -y
```

Set or change the password for the `kali` user. Run this as root inside the container:

```sh
cd ~/proot-distro-nh
python proot-distro.py login kali -- passwd kali
```

## Update and reinstall

Run the installer again. It updates `~/proot-distro-nh` and asks about the existing `kali` container. Answer `n` to keep your files or `y` to reinstall from the latest OCI release.

To keep the old container and add a second one:

```sh
cd ~/proot-distro-nh
python -m nethunter.install_oci --name kali2
python proot-distro.py login kali2
```

## Troubleshooting

If `kali` already exists, the installer asks before touching it. Use `python -m nethunter.install_oci --name othername` to install beside it.

If a shell starts slowly, check that `/root/.cache` exists inside the container. Current releases create it during the image build and warm the zsh completion cache.

The pip problem in older Kali images comes from the platformdirs utility. The fix is documented in the [fixpip3 repository](https://github.com/BDhackers009/fixpip3).

## What this cannot do

This is a rootless proot container. It cannot use Wi-Fi monitor mode, packet injection, USB HID or BadUSB, Bluetooth Arsenal, or the phone's internal Wi-Fi hardware. Those need a rooted device and a device-specific NetHunter kernel. Tools that do not need direct hardware access work normally.

## Video tutorial

[Watch the installation walkthrough](https://youtu.be/89e1o8z7wr0)

## Credits

- [termux/proot-distro](https://github.com/termux/proot-distro) for the container manager.
- [Kali Linux](https://www.kali.org/) for the rootfs and tools.
- Mustakim Ahmed Sifat (BDhaCkers009) for this project.

Maintainer: [Mustakim Ahmed Sifat](https://github.com/BDhaCKers009)
