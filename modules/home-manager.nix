{ inputs, ... }:
{
	flake.modules.nixos.desktop = {
		imports = [ inputs.home-manager.nixosModules.home-manager ];
		home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			backupFileExtension = "bak";
		};
	};
}
