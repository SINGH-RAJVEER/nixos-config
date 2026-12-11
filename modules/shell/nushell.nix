{ ... }:
{
	flake.modules.homeManager.desktop =
		{ lib, pkgs, ... }:

		{
			programs.nushell = {
				enable = true;

				loadSessionVariables = true;

				extraEnv = lib.concatStrings [
					"$env.PROMPT_INDICATOR_VI_NORMAL = \" \"\n"
					"$env.PROMPT_INDICATOR_VI_INSERT = \"\"\n"
					"$env.EDITOR = \"nvim\"\n"
					"$env.VISUAL = \"nvim\"\n"
					"$env.BUN_INSTALL = ($env.HOME | path join \".bun\")\n"
					"$env.FZF_DEFAULT_OPTS = \"--ansi --preview 'bat --color=always --style=header,grid --line-range :100 {}'\"\n"
					"\n"
					"# paths\n"
					"$env.PATH = ($env.PATH | split row (char esep) | append ($env.HOME | path join \".cargo/bin\"))\n"
					"$env.PATH = ($env.PATH | split row (char esep) | append ($env.BUN_INSTALL | path join \"bin\"))\n"
				];

				extraConfig = lib.concatStrings [
					"$env.config = {\n"
					"    show_banner: false,\n"
					"    edit_mode: \"vi\",\n"
					"\n"
					"    history: {\n"
					"        max_size: 10_000_000,\n"
					"        sync_on_enter: true,\n"
					"        file_format: \"sqlite\",\n"
					"        isolation: true,\n"
					"    },\n"
					"\n"
					"    completions: {\n"
					"        case_sensitive: false,\n"
					"        quick: true,\n"
					"        partial: true,\n"
					"        algorithm: \"prefix\",\n"
					"        external: {\n"
					"            enable: true,\n"
					"            max_results: 100,\n"
					"        }\n"
					"    },\n"
					"\n"
					"    ls: {\n"
					"        use_ls_colors: true,\n"
					"        clickable_links: true,\n"
					"    },\n"
					"\n"
					"    rm: {\n"
					"        always_trash: true,\n"
					"    },\n"
					"\n"
					"    hooks: {\n"
					"        env_change: {\n"
					"            PWD: [\n"
					"                { |before, after| ls | print }\n"
					"            ]\n"
					"        }\n"
					"    }\n"
					"}\n"
					"\n"
					"# jj commit wrapper\n"
					"def commit [...msg] {\n"
					"    let message = ($msg | str join \" \")\n"
					"    if ($message | is-empty) {\n"
					"        echo \"Usage: commit <message>\"\n"
					"        return 1\n"
					"    }\n"
					"    jj commit -m $message\n"
					"}\n"
					"\n"
					"# fzf previews wrapper\n"
					"def --wrapped fzf [...args] {\n"
					"    with-env { SHELL: \"${pkgs.bash}/bin/bash\" } {\n"
					"        ^fzf ...$args\n"
					"    }\n"
					"}\n"
					"\n"
					"# fzf wrapper\n"
					"def ff [] {\n"
					"    let files = (fzf --multi)\n"
					"    if ($files | is-empty) {\n"
					"        return\n"
					"    }\n"
					"    nvim ...($files | split row \"\\n\")\n"
					"}\n"
					"\n"
					"def update [] {\n"
					"    nix flake update --flake /home/rajveer/.config/nixos\n"
					"    if $env.LAST_EXIT_CODE == 0 {\n"
					"        sudo nixos-rebuild switch --flake /home/rajveer/.config/nixos#nixos -L --show-trace\n"
					"    }\n"
					"}\n"
				];

				shellAliases = {
					# NixOS
					build = "sudo nixos-rebuild switch --flake /home/rajveer/.config/nixos#nixos -L --show-trace";

					# Navigation
					".." = "cd ..";
					"..." = "cd ../..";
					"...." = "cd ../../..";

					# Supergfxctl
					sup = "supergfxctl";
					int = "supergfxctl -m Integrated";
					hyb = "supergfxctl -m Hybrid";
					dgpu = "supergfxctl -m AsusMuxDgpu";

					# Utils
					ll = "ls -l";
					la = "ls -a";
					cat = "bat --theme=\"OneHalfDark\"";
					grep = "rg";
					j = "zellij";
					hd = "hunk diff";
					bt = "btop";
					ds = "devenv shell";

					# Safety
					rm = "rm -i";
					cp = "cp -i";
					mv = "mv -i";

					# Git
					add = "git add .";
					g = "git";
					push = "git push origin";
					gd = "git diff";

					# jj
					js = "jj status";
					jd = "jj diff";
					jm = "jj bookmark move";
					jp = "jj git push --bookmark";
					jsq = "jj squash";

					# opencode
					oc = "opencode";

					# Nvim
					vi = "nvim";
					vim = "nvim";
				};
			};
		};
}
