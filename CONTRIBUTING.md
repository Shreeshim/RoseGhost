# Contributing to RoseGhost

This repository maintains the RoseGhost launcher, Ubuntu packaging, icon, and preset. For issues isolated to upstream Ghostty, see [Ghostty’s contribution guide](https://github.com/ghostty-org/ghostty/blob/main/CONTRIBUTING.md).

## Report an issue

Include your Ubuntu version, CPU architecture, desktop environment, and whether you are using Wayland or X11. Add the output of `dpkg-query -W roseghost`, the steps to reproduce, and whether the issue occurs with the RoseGhost preset enabled. Remove sensitive paths, commands, and terminal contents before sharing logs.

## Propose a change

Keep each pull request focused and describe what you tested. For preset changes, run `roseghost +validate-config --config-file="$PWD/preset/config.roseghost"`. For icon changes, check the launcher at 32 pixels as well as at a larger size. For build changes, include the Ubuntu release and architecture you tested.
