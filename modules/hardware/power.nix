{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		powerManagement.enable = true;
		services.upower = {
			enable = true;
			percentageAction = 2;
			criticalPowerAction = "PowerOff";
			allowRiskyCriticalPowerAction = true;
		};
		services.logind.settings.Login = {
			HandleLidSwitch = "suspend";
			HandleLidSwitchExternalPower = "ignore";
		};
	};
}
