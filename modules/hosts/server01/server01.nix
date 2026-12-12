{ self, inputs, ... }:
{
  flake.nixosConfigurations.server01 = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = with self.modules.nixos; [
      ./_hardware-configuration.nix
      inputs.disko.nixosModules.disko
      inputs.sops-nix.nixosModules.sops
      server
    ];
  };
}
