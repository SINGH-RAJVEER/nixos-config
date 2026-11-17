{
	description = "NixOS flake";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

		home-manager = {
			url = "github:nix-community/home-manager/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.1.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		noctalia = {
			url = "github:noctalia-dev/noctalia";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		zen-browser = {
			url = "github:0xc000022070/zen-browser-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		helium-browser = {
			url = "github:oxcl/nix-flake-helium-browser";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		sidra = {
			url = "github:wimpysworld/sidra";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nixbox = {
			url = "github:SINGH-RAJVEER/nixbox/dev";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nix-t3code = {
			url = "github:limwa/nix-t3code";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		delta-nix = {
			url = "github:zed-industries/delta-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nix-claude-code = {
			url = "github:ryoppippi/nix-claude-code";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		niri = {
			url = "github:SINGH-RAJVEER/niri";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		noxi = {
			url = "github:SINGH-RAJVEER/noxi";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		vsr-player = {
			url = "github:SINGH-RAJVEER/vsr-player";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		ladybird = {
			url = "github:SINGH-RAJVEER/ladybird";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, lanzaboote, ... }@inputs: {
		nixosConfigurations = {
			"nixos" = nixpkgs.lib.nixosSystem {
				specialArgs = {
					inherit inputs;
				};
				modules = [
					./configuration.nix

					home-manager.nixosModules.home-manager

					lanzaboote.nixosModules.lanzaboote

					({ pkgs, lib, ... }: {

						environment.systemPackages = [
							pkgs.sbctl
						];

						boot.loader.systemd-boot.enable = lib.mkForce false;

						boot.lanzaboote = {
							enable = true;
							pkiBundle = "/var/lib/sbctl";
						};
					})
				];
			};
		};
	};
}
