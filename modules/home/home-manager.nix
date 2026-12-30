{ inputs, ... }:
let
  settings = {
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
  };
in
{
  flake.modules.nixos.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    config = settings;
  };
  flake.modules.darwin.home-manager = {
    imports = [ inputs.home-manager.darwinModules.home-manager ];
    config = settings;
  };
}
