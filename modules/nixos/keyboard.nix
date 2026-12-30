{
  flake.modules.nixos.keyboard = {
    # Keyboard Mapping
    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main.capslock = "esc";
      };
    };
  };
}
