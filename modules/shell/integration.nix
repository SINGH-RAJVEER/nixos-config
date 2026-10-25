{ ... }:
{
	flake.modules.homeManager.desktop = { ... }: {
		programs = {
			zoxide = {
				enable = true;
				enableNushellIntegration = true;
			};

			carapace = {
				enable = true;
				enableNushellIntegration = true;
			};

			direnv = {
				enable = true;
				nix-direnv.enable = true;
				enableNushellIntegration = true;
			};

			git = {
				enable = true;
				settings = {
					credential."https://github.com".helper = "!gh auth git-credential";
				};
			};
		};
	};
}
