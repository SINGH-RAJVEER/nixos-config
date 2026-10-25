{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		virtualisation.podman.enable = true;
	};
}
