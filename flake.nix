{
  description = "MasterOfCubesAU Nix Config";

  inputs = {
    # Unstable Nix Packages
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Flake Parts
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # Home Manager
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Nix Darwin
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Mac App Util
    mac-app-util = {
      url = "github:hraban/mac-app-util";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NixWSL
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Rocksmith
    nixos-rocksmith = {
      url = "github:re1n0/nixos-rocksmith/release";
    };

    # Steam Config
    steam-config-nix = {
      url = "github:different-name/steam-config-nix";
      inputs.flake-parts.follows = "flake-parts";
    };

    # Sops
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Steam Deck
    jovian = {
      url = "github:Jovian-Experiments/Jovian-NixOS";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Ableton
    ableton-linux = {
      url = "github:shibco/ableton-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Native Access
    native-access = {
      url = "github:selimbucher/native-instruments";
    };

    # Disko
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      flake-parts,
      ...
    }:
    flake-parts.lib.mkFlake {
      inherit inputs;
    } (inputs.import-tree ./modules);
}
