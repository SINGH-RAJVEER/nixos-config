{ ... }:
{
	flake.modules.nixos.desktop = { config, ... }: {
		nix.settings = {
			experimental-features = [
				"nix-command"
				"flakes"
			];
			auto-optimise-store = true;
			trusted-users = [
				"root"
				"@wheel"
			];
		};
		nixpkgs.config.allowUnfree = true;
		nix.gc = {
			automatic = true;
			dates = "weekly";
			options = "--delete-older-than 7d";
		};
	};
}
