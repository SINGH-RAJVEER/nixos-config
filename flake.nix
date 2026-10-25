{
	description = "Rajveer's dendritic NixOS configuration";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		home-manager.url = "github:nix-community/home-manager/master";
		lanzaboote.url = "github:nix-community/lanzaboote/v1.1.0";
		noctalia.url = "github:noctalia-dev/noctalia";
		zen-browser.url = "github:0xc000022070/zen-browser-flake";
		helium-browser.url = "github:oxcl/nix-flake-helium-browser";
		sidra.url = "github:wimpysworld/sidra";
		llm-agents.url = "github:numtide/llm-agents.nix";
		nixbox.url = "github:SINGH-RAJVEER/nixbox";

		flake-parts = {
			url = "github:hercules-ci/flake-parts";
			inputs.nixpkgs-lib.follows = "nixpkgs";
		};
		import-tree.url = "github:denful/import-tree";
	};

	outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
