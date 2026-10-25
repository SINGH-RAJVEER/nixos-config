{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		programs.nano.enable = false;
	};
}
