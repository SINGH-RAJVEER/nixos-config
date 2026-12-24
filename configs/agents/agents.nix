{ lib, ... }:
let
	agentsFile = ./AGENTS.md;
	skillsDir = ./skills;

	skillNames = builtins.attrNames (
		lib.filterAttrs (_: type: type == "directory") (builtins.readDir skillsDir)
	);

	mkSkillLinks = prefix:
		lib.listToAttrs (map (name: {
			name = "${prefix}/${name}";
			value.source = skillsDir + "/${name}";
		}) skillNames);
in
{
	home.file = lib.mkMerge [
		{
			"AGENTS.md".source = agentsFile;
			".claude/CLAUDE.md".source = agentsFile;
			".codex/AGENTS.md".source = agentsFile;
		}
		(mkSkillLinks ".agents/skills")
		(mkSkillLinks ".claude/skills")
		(mkSkillLinks ".codex/skills")
	];

	xdg.configFile = lib.mkMerge [
		{
			"opencode/AGENTS.md".source = agentsFile;
		}
		(mkSkillLinks "opencode/skills")
	];
}
