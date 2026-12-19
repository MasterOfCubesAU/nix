{
  flake.modules.homeManager.eza =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [ eza ];
    };
}
