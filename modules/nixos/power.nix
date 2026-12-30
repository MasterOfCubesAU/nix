{
  flake.modules.nixos.power = {
    # Power Management
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;
  };
}
