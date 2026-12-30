{ self, ... }: {
  flake.modules.nixos.desktop = {
    imports = with self.modules.nixos; [
      core
      display
      audio
      printing
      bluetooth
      power
      keyboard
      home-manager
    ];
  };
}
