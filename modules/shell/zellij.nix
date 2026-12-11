{ ... }:
{
	flake.modules.homeManager.desktop = { ... }: {
		programs.zellij.enable = true;

		xdg.configFile."zellij/config.kdl".source = ../../assets/zellij/config.kdl;
	};
}
