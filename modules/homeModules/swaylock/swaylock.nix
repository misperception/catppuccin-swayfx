{
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    ...
  }: {
    options.catppuccin-swayfx.swaylock = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the swaylock lockscreen";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable && config.catppuccin-swayfx.swaylock.enable) {
      programs.swaylock = {
        enable = true;
      };
    };
  };
}
