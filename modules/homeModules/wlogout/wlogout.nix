{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    ...
  }: {
    options.catppuccin-swayfx.wlogout = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the wlogout menu";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable
      && config.catppuccin-swayfx.wlogout.enable) {
      home.file.".config/wlogout/icons".source = ./icons;
      catppuccin.wlogout.enable = false;
      programs.wlogout = {
        enable = true;
        style = import ./_style.nix {
          palette = self.lib.palette;
          inherit config;
        };
      };
    };
  };
}
