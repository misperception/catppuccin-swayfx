{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    ...
  }: {
    options.catppuccin-swayfx.swayosd = {
      enable = lib.mkOption {
        default = true;
        description = "Enable SwayOSD, an indicator daemon";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable
      && config.catppuccin-swayfx.swayosd.enable) {
      services.swayosd = {
        enable = true;
        stylePath = "${config.home.homeDirectory}/.config/swayosd/style.css";
      };
      home.file.".config/swayosd/style.css".text = import ./_style.nix {
        palette = self.lib.palette;
        inherit config;
      };
    };
  };
}
