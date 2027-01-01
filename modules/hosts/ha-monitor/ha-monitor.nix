{ self, inputs, ... }:
{
  # System Definition
  flake.nixosConfigurations.ha-monitor = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      # Hardware Configuration
      ./_hardware-configuration.nix
      inputs.disko.nixosModules.disko

      # User Modules
      ha-monitor-core
    ];
  };

  flake.modules.nixos.ha-monitor-core = { pkgs, lib, ... }: {
    imports = with self.modules.nixos; [
      core
      disk-config
    ];

    nix.settings.trusted-users = [ "@wheel" ];

    # System Version
    system.stateVersion = "26.05";

    programs.firefox = {
      enable = true;
      policies = {
        DisableAppUpdate = true;
        DisableDeveloperTools = true;
        DisableFirefoxAccounts = true;
        DisablePrivateBrowsing = true;
        OverrideFirstRunPage = "";
        NoDefaultBookmarks = true;
      };
    };

    services.cage = {
      enable = true;
      restartIfChanged = true;
      user = "home";
      program = "${lib.getExe pkgs.firefox} --kiosk 192.168.1.252:8123";
      extraArguments = [
        "-m"
        "last"
      ];
    };

    systemd.services."cage-tty1" = {
      serviceConfig = {
        Restart = "always";
        RestartSec = 2;
      };
      unitConfig.StartLimitIntervalSec = 0;
    };

    users.users.home = {
      isNormalUser = true;
      initialPassword = "password";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    # SSH
    services.openssh.enable = true;

    # Bootloader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    # Networking
    networking.hostName = "ha-monitor";
  };
}
