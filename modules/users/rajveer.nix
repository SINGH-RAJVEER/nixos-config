{ ... }:
{
	flake.modules.nixos.desktop =
		{
			config,
			lib,
			pkgs,
			...
		}:
		{
			users.users.rajveer = {
				isNormalUser = true;
				description = "Rajveer Singh";
				shell = pkgs.nushell;
				autoSubUidGidRange = true;
				extraGroups = [
					"wheel"
					"networkmanager"
				];
			};
		};
	flake.modules.homeManager.desktop = { ... }: {
		home = {
			username = "rajveer";
			homeDirectory = "/home/rajveer";
			enableNixpkgsReleaseCheck = false;
		};
		home.stateVersion = "26.05";
	};
}
