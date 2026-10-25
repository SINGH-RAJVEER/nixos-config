{ inputs, ... }:
{
	flake.modules.homeManager.desktop = { pkgs, ... }: {
		home.packages = with pkgs; [
			inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
			inputs.sidra.packages."${pkgs.stdenv.hostPlatform.system}".default
		];
	};
}
