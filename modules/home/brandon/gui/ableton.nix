{ inputs, ... }:
{
  # flake.modules.nixos.ableton = { pkgs, ... }: {
  #   # Ableton
  #   environment.systemPackages = [
  #     inputs.ableton-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
  #   ];
  # };

  flake.modules.homeManager.ableton = { pkgs, ... }: {
    home.packages = [
      inputs.native-access.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.ableton-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
