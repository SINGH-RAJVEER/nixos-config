{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		zramSwap = {
			enable = true;
			algorithm = "zstd";
			memoryPercent = 50;
		};
	};
}
