# Managed by nixbox. Do not edit by hand.
{ inputs, pkgs, ... }:
{
	home.packages = [
		# nixbox:packages:start
		pkgs.antigravity-cli
		pkgs.bat
		pkgs.brightnessctl
		pkgs.codex
		pkgs.devenv
		pkgs.discord
		pkgs.exfatprogs
		pkgs.fd
		pkgs.fzf
		pkgs.gh
		pkgs.git
		pkgs.git-lfs
		pkgs.hunk
		pkgs.jujutsu
		pkgs.lmstudio
		pkgs.mission-center
		pkgs.mpv
		pkgs.obsidian
		pkgs.onlyoffice-desktopeditors
		pkgs.opencode
		pkgs.openssl
		pkgs.pavucontrol
		pkgs.pcmanfm
		pkgs.podman-desktop
		pkgs.qbittorrent
		pkgs.ripgrep
		pkgs.seahorse
		pkgs.spotify
		pkgs.thunderbird
		pkgs.tor-browser
		pkgs.xwayland-satellite
		pkgs.zed-editor-fhs
		pkgs.zellij
		# nixbox:packages:end
		# nixbox:flake-packages:start
		inputs.ladybird.packages.${pkgs.stdenv.hostPlatform.system}.ladybird # github:SINGH-RAJVEER/ladybird
		inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-cli-nightly # github:SINGH-RAJVEER/nixbox
		inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-nightly # github:SINGH-RAJVEER/nixbox
		inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-tui-nightly # github:SINGH-RAJVEER/nixbox
		inputs.noxi.packages.${pkgs.stdenv.hostPlatform.system}.noxi # github:SINGH-RAJVEER/noxi
		inputs.vsr-player.packages.${pkgs.stdenv.hostPlatform.system}.vsr-player # github:SINGH-RAJVEER/vsr-player
		inputs.nix-t3code.packages.${pkgs.stdenv.hostPlatform.system}.t3code # github:limwa/nix-t3code
		inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default # github:noctalia-dev/noctalia
		inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default # github:oxcl/nix-flake-helium-browser
		inputs.nix-claude-code.packages.${pkgs.stdenv.hostPlatform.system}.latest # github:ryoppippi/nix-claude-code
		inputs.delta-nix.packages.${pkgs.stdenv.hostPlatform.system}.delta # github:zed-industries/delta-nix
		# nixbox:flake-packages:end
	];
}
