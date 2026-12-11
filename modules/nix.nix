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
			max-jobs = 3;
			cores = 6;
		};
		systemd.services.nix-daemon.serviceConfig = {
			MemoryHigh = "9G";
			MemoryMax = "11G";
		};
		nixpkgs.config.allowUnfree = true;
		nix.gc = {
			automatic = true;
			dates = "weekly";
			options = "--delete-older-than 7d";
		};
		nix.optimise.automatic = true;
		system.autoUpgrade.enable = true;
	};
}
