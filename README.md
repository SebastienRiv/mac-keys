# mac-keys

**Use your Mac keyboard on Linux the macOS way.** ⌘C / ⌘V to copy and paste (even in the terminal), ⌘Tab to switch apps, ⌥ for special characters, and the right Mac layout for your language, set up for you when you install.

Made for Ubuntu in a virtual machine on a Mac (UTM, Parallels, VMware Fusion). It also works for Linux installed directly on a Mac, and with any Debian-based distribution.

[Version française](README.fr.md)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/SebastienRiv/mac-keys/main/install.sh | sh
```

Or download `mac-keys_all.deb` from the [Releases](https://github.com/SebastienRiv/mac-keys/releases) page and run:

```bash
sudo apt install ./mac-keys_all.deb
```

During installation you are asked for **the language of your Mac keyboard**. mac-keys preselects your current language. Log out and back in once installation is done.

## What you get

| On your Mac keyboard | On Linux |
|---|---|
| ⌘C ⌘V ⌘X | copy, paste, cut, **including in the terminal** |
| ⌘Z ⌘⇧Z ⌘A ⌘S ⌘F ⌘T ⌘W ⌘Q ⌘N ⌘P… | same as on macOS |
| ⌘Tab / ⌘⇧Tab | switch application |
| ⌘Space | search (GNOME overview) |
| ⌘H | hide window |
| ⌘← ⌘→ / ⌘↑ ⌘↓ | start/end of line, start/end of text |
| ⌘⌫ | delete to start of line |
| ⌥ + key | special characters printed on your keyboard (French: ⌥N = ~, ⌥( = {…) |
| ⌥← ⌥→ / ⌥⌫ | move or delete by word |
| ⌃ Control | stays Control: ⌃C still stops a command in the terminal, as in macOS |

Supported layouts: French (France, Belgium, Switzerland), German (Germany, Austria, Switzerland), English (US, UK), Spanish, Italian, Portuguese, Dutch, Swedish, Norwegian, Danish and Finnish. You can also pick "keep my current layout" to get the shortcuts only.

## Commands

```bash
mac-keys status                  # current layout, service state
mac-keys list                    # available layouts
sudo mac-keys set-layout de      # change layout (or: sudo dpkg-reconfigure mac-keys)
```

## How it works

- **[keyd](https://github.com/rvaiya/keyd)**, a small key-remapping service from the official Ubuntu/Debian repositories, makes ⌘ behave like Ctrl and ⌥ behave like AltGr. keyd works at the kernel input level, so it works the same on Wayland, X11 and in the text console. The rules are in `/etc/mac-keys/keyd.conf`, and you can edit them (then run `sudo keyd reload`).
- ⌘C / ⌘V / ⌘X are sent as **Ctrl+Insert / Shift+Insert / Shift+Delete**. Every Linux app understands these, and so do terminals, where plain Ctrl+C has to keep meaning "interrupt". mac-keys sets the terminal side for Ptyxis and GNOME Terminal.
- The **Macintosh version of your layout** is set system-wide (`localectl`) and for each GNOME user at login, so every key types what is printed on it.

## Good to know

- **UTM / Parallels**: if macOS catches ⌘Tab or ⌘Space before the VM does, turn on keyboard capture in the VM settings.
- Inside the terminal, ⌘T / ⌘W are not new tab / close tab. Use ⌃⇧T / ⌃⇧W.
- GNOME shortcuts that use the Super key are no longer reachable with ⌘, except ⌘Space.
- **Emergency stop**: if the keyboard ever misbehaves, press **Backspace + Escape + Enter** together. This stops keyd.
- Desktops other than GNOME (KDE, XFCE…) get the shortcuts and the system layout, but the per-user layout is not set automatically.

## Uninstall

```bash
sudo apt remove mac-keys          # shortcuts off immediately
sudo apt purge mac-keys keyd      # also forget the settings and remove keyd
```

Your keyboard layout is left as it is. Change it in *Settings → Keyboard* if you want.

## Why not Toshy or Kinto?

[Kinto.sh](https://github.com/rbreaves/kinto) and [Toshy](https://github.com/RedBearAK/toshy) are great projects with the same goal. Kinto is no longer maintained and was built for X11. Toshy is very complete: it changes shortcuts per application. The cost is a Python environment, packages downloaded from PyPI, a GNOME Shell extension on Wayland, and several background services.

mac-keys takes a smaller path. It is one service from the distribution repositories (keyd) and a short configuration file, with nothing downloaded at install time and no shell extension that can break when GNOME is updated. It also sets up the keyboard layout, which neither of the other two does. If you need different shortcuts in each application, Toshy is the better choice.

## Build from source

```bash
make          # → dist/mac-keys_<version>_all.deb
make install
```

Pushing a `v*` tag builds the package on GitHub Actions and publishes a release.

## License

MIT
