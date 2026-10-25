{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		programs.nix-ld.enable = true;
	};
}
