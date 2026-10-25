{ ... }:
{
	flake.modules.homeManager.desktop =
		{ lib, pkgs, ... }:

		{
			home.packages = [
				pkgs.jj-starship
			];

			programs.starship = {
				enable = true;
				enableNushellIntegration = true;

				settings = {
					add_newline = true;
					command_timeout = 1000;

					format = lib.concatStrings [
						"[╭─](bold green)$directory\${custom.jj}\${custom.jj_files}\n"
						"[╰─](bold green)$character\n"
					];

					directory = {
						style = "bold blue";
						truncation_length = 5;
						truncate_to_repo = false;
					};

					custom.jj = {
						description = "Git and Jujutsu repository information";
						when = "jj-starship detect";
						shell = [ "${pkgs.jj-starship}/bin/jj-starship" ];
						format = "$output";
					};

					custom.jj_files = {
						description = "Jujutsu working-copy file status";

						when = lib.concatStrings [
							"jj root >/dev/null 2>&1\n"
						];

						command = lib.concatStrings [
							"jj status --no-pager --color never |\n"
							"  awk '\n"
							"    /^Working copy changes:/ { active = 1; next }\n"
							"    /^Working copy/ { active = 0 }\n"
							"\n"
							"    active && /^M / { modified++ }\n"
							"    active && /^A / { added++ }\n"
							"    active && /^D / { deleted++ }\n"
							"    active && /^R / { renamed++ }\n"
							"    active && /^C / { conflicted++ }\n"
							"\n"
							"    END {\n"
							"      if (modified) printf \" M:%d\", modified\n"
							"      if (added) printf \" A:%d\", added\n"
							"      if (deleted) printf \" D:%d\", deleted\n"
							"      if (renamed) printf \" R:%d\", renamed\n"
							"      if (conflicted) printf \" C:%d\", conflicted\n"
							"    }\n"
							"  '\n"
						];

						format = "[$output](bold red)";
						shell = [
							"${pkgs.bash}/bin/bash"
							"--noprofile"
							"--norc"
						];
					};

					character = {
						success_symbol = "[➜](bold green)";
						error_symbol = "[✗](bold red)";
					};

					git_branch.disabled = true;
					git_status.disabled = true;
					git_commit.disabled = true;
					git_state.disabled = true;
					git_metrics.disabled = true;
				};
			};
		};
}
