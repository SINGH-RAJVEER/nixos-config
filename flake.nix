{
	description = "Rajveer's dendritic NixOS configuration";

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

		noxi = {
			url = "github:SINGH-RAJVEER/noxi";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		flake-parts = {
			url = "github:hercules-ci/flake-parts";
			inputs.nixpkgs-lib.follows = "nixpkgs";
		};
		import-tree.url = "github:denful/import-tree";
	};

	outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
