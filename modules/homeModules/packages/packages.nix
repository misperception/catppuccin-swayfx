{
  flake.homeModules.catppuccin-swayfx = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.catppuccin-swayfx = {
      extraPackages = lib.mkOption {
        default = [];
        description = "Extra packages to be installed alongside SwayFX";
        type = lib.types.listOf lib.types.package;
      };
      packages = lib.mkOption {
        default =
          (with pkgs; [
            wl-clipboard
            sway-contrib.grimshot
            pavucontrol
            libnotify
            wdisplays
          ])
          ++ config.catppuccin-swayfx.extraPackages;
        description = "List of packages to be installed with SwayFX. Do not use this unless you know what you're doing, use extraPackages instead.";
        type = lib.types.listOf lib.types.package;
      };
    };
    config = lib.mkIf config.catppuccin-swayfx.enable {
      home.packages = config.catppuccin-swayfx.packages;
    };
  };
}
