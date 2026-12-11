{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		documentation = {
			man.enable = false;
			nixos.enable = false;
		};
	};
}
