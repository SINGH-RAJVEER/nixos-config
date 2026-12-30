{
	description = "NixOS flake";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

		# Temporary: devenv and mission-center do not build at the locked nixpkgs revision.
		# Remove this input, and its uses in home.nix, after the next nixpkgs update.
		nixpkgs-fixed.url = "github:NixOS/nixpkgs/c4761e97a7a1219b83355ea42658cecc5f6d9b40";

		ardia = {
			url = "github:ardia-browser/ardia";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		home-manager = {
			url = "github:nix-community/home-manager/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.1.0";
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

		# nixbox, nix-t3code, noxi, llm-agents and sonora keep their own nixpkgs so their binary caches hit.
		# nixbox caches its nightly release tags, not the dev branch: change the tag to update it.
		nixbox.url = "github:SINGH-RAJVEER/nixbox/nightly-20261228T135535Z.204";

		nix-t3code.url = "github:limwa/nix-t3code";

		noxi.url = "github:SINGH-RAJVEER/noxi";

		rex = {
			url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		llm-agents.url = "github:numtide/llm-agents.nix";

		# The stable branch only moves once its build is in the cache.
		sonora.url = "github:sonorahq/sonora/stable";

		hex = {
			url = "github:anomalyco/hex";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { nixpkgs, home-manager, lanzaboote, ... }@inputs: {
		nixosConfigurations = {
			"nixos" = nixpkgs.lib.nixosSystem {
				specialArgs = {
					inherit inputs;
				};
				modules = [
					./configuration.nix

					home-manager.nixosModules.home-manager

					lanzaboote.nixosModules.lanzaboote

					({ pkgs, ... }: {

						environment.systemPackages = [
							pkgs.sbctl
						];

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
