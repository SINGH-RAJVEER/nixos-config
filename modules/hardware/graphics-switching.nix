{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.supergfxd.enable = true;
	};
}
