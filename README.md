# ridgeline

My personal NixOS configuration, managed as a Nix flake. Every host is named
after an Appalachian ridge, and this repo is the line that runs through them.

## Hosts

| Host | Platform |
| --------- | ------------ |
| blueridge | x86_64-linux |
| sideling | x86_64-linux |
| smoky | x86_64-linux |

## Installer ISO

`just iso` (or `nix build .#iso`) builds a minimal installer at `result/iso/`.
It boots into my user with base's shell, ssh key, nix settings and caches, plus
ZFS, bcachefs, disko, nixos-facter and tack, and carries this checkout at
`/etc/ridgeline`. To set up a host from it:

```sh
sudo nixos-facter -o facter.json  # hardware report for modules/hosts/<host>/facter.json
sudo disko-install --flake /etc/ridgeline#<host> --disk main /dev/<disk>
```

## Structure

```
modules/
  hosts/      one folder per host: host.nix, imports.nix, disks, network, facter.json
  features/   everything a host can import, one file (or folder) per feature
  meta/       the flake's own plumbing: configurations, owner, lib, devshell
secrets/      sops-nix encrypted secrets
```

Every `.nix` file under `modules/` is imported (flake-parts, via devfmt's
`importTree`). A feature adds to the NixOS and Home Manager classes it needs
(`flake.modules.nixos.<class>`, `flake.modules.homeManager.<class>`), and a
host's `imports.nix` picks classes.

## Inputs

Inputs are pinned with [tack](https://github.com/manic-systems/tack) in
`.tack/pins.toml`, locked in `.tack/pins.lock.json`, so there is no
`flake.lock`. The flake still works as usual (`nixos-rebuild --flake`,
`nix build`); nix only reads the lock.

- `just update` moves every pin, or `just update-input nixpkgs` just one. Every
  host has tack v2 installed, from the `tack` pin.
- `just` lists the other recipes: `switch`, `build <host>`, `upgrade` (pull
  `tested-<host>` now), `check`, `fmt`.
- The "Update tack pins" workflow does that daily and commits the lock; CI then
  promotes each host that builds to `tested-<host>` for autoUpgrade.
- `.tack/default.nix` is tack's resolver, vendored under EUPL-1.2.

## Key inputs

- [nixpkgs](https://github.com/NixOS/nixpkgs) (26.05)
- [home-manager](https://github.com/nix-community/home-manager)
- [disko](https://github.com/nix-community/disko)
- [sops-nix](https://github.com/Mic92/sops-nix)
- [stylix](https://github.com/danth/stylix)
- [niri](https://github.com/niri-wm/niri)
