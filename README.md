# RoseGhost

RoseGhost is an independent Linux terminal based on [Ghostty](https://ghostty.org/). This Ubuntu preview includes a white ghost icon with a vivid pink outline and a dark `>_` prompt. An optional preset adds an orange active tab, a dark background, and familiar keyboard shortcuts.

<img src="source-tweaks/roseghost.svg" alt="White ghost with a pink outline and a dark terminal prompt on its belly" width="112">

## Install on Ubuntu

The preview targets **Ubuntu 26.04 LTS on 64-bit x86 (amd64)**. RoseGhost installs alongside Ghostty with its own launcher and configuration directory.

Download the `.deb` and `SHA256SUMS` from the [Ubuntu preview release](https://github.com/Shreeshim/RoseGhost/releases/tag/v1.3.0-roseghost2). Run these commands from the download directory.

```sh
sha256sum -c SHA256SUMS &&
  sudo apt install './roseghost_1.3.0~us1-0ubuntu1.2+roseghost2_amd64.deb'
```

Launch **RoseGhost** from the application menu or run `roseghost`.

**Ctrl+W** closes the focused tab by default.

## Try the preset

From the repository root, run this command to open a separate window with the preset.

```sh
roseghost --gtk-single-instance=false --config-default-files=false \
  --config-file="$PWD/preset/config.roseghost"
```

| Shortcut | Action |
| --- | --- |
| Ctrl+T | Open a new tab |
| Ctrl+W | Close the focused tab |
| Ctrl+D | Split the terminal to the right |
| Ctrl+C | Copy when text is selected |
| Ctrl+V | Paste |
| Ctrl+A | Select all |

For a fresh RoseGhost configuration, place `preset/config.roseghost` and `preset/active-tab.css` in `${XDG_CONFIG_HOME:-$HOME/.config}/roseghost/`. If you already have a RoseGhost configuration, merge the settings you want and place `active-tab.css` next to it.

## Source and attribution

RoseGhost is based on Ubuntu’s Ghostty source package `1.3.0~us1-0ubuntu1.2`. See [BUILDING.md](BUILDING.md) for build steps and [CONTRIBUTING.md](CONTRIBUTING.md) to report issues or propose changes.

Ghostty was created by Mitchell Hashimoto and is developed by the Ghostty contributors. [Upstream MIT license](LICENSE) · [Attribution](NOTICE.md)
