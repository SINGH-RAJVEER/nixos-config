{ inputs, ... }:
{
    imports = [
        inputs.rex.homeManagerModules.default
    ];

    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
    };

    programs.rex.enable = true;

    services.rex = {
        enable = true;
        tailscale.enable = true;
    };
}
