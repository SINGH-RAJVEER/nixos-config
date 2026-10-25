# NixOS configuration

This configuration uses [the dendritic pattern](https://github.com/mightyiam/dendritic) with [flake-parts](https://flake.parts/options/flake-parts-modules.html) and [import-tree](https://github.com/denful/import-tree). Every Nix file under `modules/` is a flake-parts module. `flake.nix` declares inputs and imports that tree once. Inputs are captured by the feature modules rather than passed through NixOS `specialArgs` or Home Manager `extraSpecialArgs`.

The migration lives in the JJ workspace `/home/rajveer/.config/nixos-dendritic`. It starts from a frozen copy of the existing working configuration, with the concurrent Helix file-tree and keybinding changes carried into `modules/editors/helix.nix`. The original checkout remains independent. This workspace has not been activated on the host.

Files are grouped by feature. `modules/desktop/niri.nix`, for example, supplies both NixOS session settings and the Home Manager Niri configuration. Contributions merge into `flake.modules.nixos.desktop` and `flake.modules.homeManager.desktop`. The host's disk layout, hardware settings, boot settings, Secure Boot, identity, and VM overrides merge into `flake.modules.nixos.nixos` under `modules/hosts/nixos/`. Its `configuration.nix` creates `nixosConfigurations.nixos` and attaches the home module to Rajveer's account. Non-Nix configuration files live under `assets/`.

To add a desktop feature, place a flake-parts module anywhere under `modules/`. It will be discovered automatically. It can contribute to either module class or both:

```nix
{ ... }:
{
	flake.modules.nixos.desktop = {
		services.example.enable = true;
	};
	flake.modules.homeManager.desktop = {
		programs.example.enable = true;
	};
}
```

`example` is a placeholder for an actual NixOS or Home Manager option. Files or directories prefixed with `_` are excluded from import-tree discovery. Use tabs with width four for Nix code. Shell scripts and prompt strings use explicit string escapes where necessary because Nix indented strings do not strip tab indentation.

From this workspace, validate without activating the host:

```sh
nix flake check --no-build
nix eval --raw .#nixosConfigurations.nixos.config.system.build.toplevel.drvPath
nix build .#nixosConfigurations.nixos.config.system.build.vm --out-link /tmp/nixos-dendritic-vm --max-jobs 1 --cores 2
```

The last command builds the same `system.build.vm` target used by `nixos-rebuild build-vm --flake .#nixos`. It creates a VM artifact without installing a host generation. Build concurrency is bounded because this machine previously ran out of memory during unrestricted system builds.

`modules/hosts/nixos/vm.nix` applies only to `virtualisation.vmVariant`. The VM uses two vCPUs, 4096 MiB RAM, QEMU-managed virtual disks, and a serial console. It disables Lanzaboote, physical GPU offloading, and camera authentication in the guest. The normal host configuration retains those settings and its original UUIDs. The guest retains the desktop and application packages.

Boot the guest with a disposable disk outside the checkout:

```sh
NIX_DISK_IMAGE=/tmp/nixos-dendritic.qcow2 /tmp/nixos-dendritic-vm/bin/run-nixos-vm
```

The runner falls back to software emulation when KVM is unavailable. The VM uses the configured account credentials; this migration does not add a guest password or automatic login.

The old NixBox package lists now live in `modules/packages/home.nix`, and the empty system package list was removed. NixBox's GUI, CLI, and TUI remain installed. Its configuration-writing workflow assumes conventional `configuration.nix`, `home.nix`, and generated package modules, so it needs a dendritic-aware adapter before it can manage this workspace. Edit the feature modules directly here. The existing Nushell `build` and `update` commands still reference `/home/rajveer/.config/nixos`; use the explicit commands above when validating this workspace.

Validation on 2026-10-25 passed flake checks, host evaluation, a complete VM build, and a serial boot to the NixOS login prompt. The guest boot log recorded successful Home Manager activation and display-manager startup. The graphical desktop was not interactively tested. The baseline comparison covered package names, host identity, boot and disk settings, Nix settings, user settings, MIME defaults, Ghostty, Helix, Niri, Nushell, Starship, and Zellij. Existing flake inputs retain their original pins; only flake-parts and import-tree were added.

Build and boot evidence is in `/tmp/nixos-dendritic-vm-final-build.log` and `/tmp/nixos-dendritic-vm-boot.log`. The final VM artifact is linked at `/tmp/nixos-dendritic-vm`. The evaluated configuration comparison is `/tmp/check-nixos-dendritic.nix`, against `/tmp/nixos-dendritic-baseline`. These temporary paths are local validation artifacts.
