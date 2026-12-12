{ self, ... }:
{
  flake.modules.nixos.server = {
    imports = with self.modules.nixos; [ disk-config ];

    users.users.root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEtibF2SV5ICKp3kOOPywAt3P05K9OwCbPQPOf2uis26"
    ];

    # Bootloader
    boot.loader.grub = {
      efiSupport = true;
      efiInstallAsRemovable = true;
    };
    # SSH
    services.openssh.enable = true;

    # Allow Unfree
    nixpkgs.config.allowUnfree = true;

    # Nix Experimental Features
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
