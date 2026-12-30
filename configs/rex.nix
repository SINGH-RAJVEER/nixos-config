{ inputs, ... }:
{
    imports = [
        inputs.rex.homeManagerModules.default
    ];

    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
    };

    services.rex = {
        enable = true;
        tailscale.enable = true;
    };
}
