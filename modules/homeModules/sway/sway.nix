{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    pkgs,
    ...
  }: let
    parent = config.catppuccin-swayfx;
    cfg = parent.swayfx;
    palette = self.lib.palette;
    accent = config.catppuccin-swayfx.accent;
    getColor = color: palette.${config.catppuccin-swayfx.flavor}.${color}.hex;
  in {
    options.catppuccin-swayfx.swayfx = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the SwayFX Window Manager";
        type = lib.types.bool;
      };
      package = lib.mkOption {
        default = pkgs.swayfx;
        description = "Package to use for SwayFX";
        type = lib.types.package;
      };
      isSwayFX = lib.mkOption {
        default = true;
        description = "Change to false if package selected is not SwayFX";
        type = lib.types.bool;
      };
      animationDuration = lib.mkOption {
        default = 100;
        description = "Animation duration for windows (in ms)";
        type = lib.types.int;
      };
      displays = lib.mkOption {
        description = "Attribute set of display configurations";
        type = lib.types.attrs;
      };
      modifier = lib.mkOption {
        default = "Mod4";
        description = "Modifier key for Sway";
        type = lib.types.str;
      };
    };
    config = lib.mkIf (parent.enable && cfg.enable) {
      # Fixes systemd services that rely on Sway starting before the WM.
      wayland.systemd.target = "sway-session.target";

      wayland.windowManager.sway = {
        enable = true;
        package = cfg.package;
        # SwayFX specific configurations are detected as syntax errors, disable config checks if using SwayFX
        checkConfig = !cfg.isSwayFX;
        systemd = {
          enable = true;
          xdgAutostart = true;
        };
        config = rec {
          modifier = cfg.modifier;
          input = let
            mkIfNotNull = val: lib.mkIf (val != null && val != [] && val != "") val;
            makeKeyboardConfig = set: {
              xkb_model = mkIfNotNull set.model;
              xkb_options = mkIfNotNull set.options;
              xkb_layout = mkIfNotNull set.layout;
              xkb_variant = mkIfNotNull set.variant;
            };
          in {
            "type:keyboard" =
              if config.home.keyboard != null
              then (makeKeyboardConfig config.home.keyboard)
              else (makeKeyboardConfig parent.keyboard);
          };
          fonts = {
            names = [parent.font.name];
            size = 11.0;
          };
          keybindings = lib.mkMerge [
            # Workspaces
            (
              lib.mergeAttrsList (map (
                n: let
                  workspace = toString n;
                in {
                  "${modifier}+${workspace}" = "workspace ${workspace}";
                  "${modifier}+Shift+${workspace}" = "move container to workspace ${workspace}, workspace ${workspace}";
                }
              ) [1 2 3 4 5 6 7 8 9 0])
            )
            {
              "Alt+tab" = "workspace next_on_output";
              "Alt+Shift+tab" = "workspace prev_on_output";
            }
            # Menu
            (
              lib.mkIf
              parent.wofi.enable
              {
                "${modifier}+space" = "exec pgrep wofi && killall .wofi-wrapped || wofi --show drun,run";
              }
            )
            # Notification panel
            (
              lib.mkIf
              parent.swaync.enable
              {
                "${modifier}+Shift+P" = "exec swaync-client -t";
              }
            )
            # SwayOSD
            (
              lib.mkIf
              parent.swayosd.enable
              {
                # Audio control
                "XF86AudioRaiseVolume" = "exec swayosd-client --output-volume raise";
                "XF86AudioLowerVolume" = "exec swayosd-client --output-volume lower";
                "XF86AudioMute" = "exec swayosd-client --output-volume mute-toggle";
                # Capslock and brightness
                "--release Caps_Lock" = "exec swayosd-client --caps-lock";
                "XF86MonBrightnessUp" = "exec swayosd-client --brightness raise";
                "XF86MonBrightnessDown" = "exec swayosd-client --brightness lower";
              }
            )
            (
              lib.mkIf
              parent.wlogout.enable
              {
                # Logout menu
                "${modifier}+Shift+L" = "exec pgrep wlogout && killall wlogout || exec wlogout";
              }
            )
            # General keybindings
            {
              # App launching
              "${modifier}+T" = "exec ${parent.terminal}";
              "${modifier}+E" = "exec ${parent.explorer}";
              # System commands
              "${modifier}+Q" = "kill";
              "Alt+F4" = "kill";
              # Sway windowing
              "${modifier}+Shift+F" = "floating toggle";
              "Alt+Return" = "fullscreen";
              "F11" = "fullscreen";
              "${modifier}+s" = "scratchpad show";
              "${modifier}+Shift+s" = "move scratchpad";
              "--whole-window ${modifier}+button2" = "move scratchpad";
              # Sway commands
              "Ctrl+${modifier}+R" = "exec swaymsg reload";
              # Screenshotting
              "Print" = "exec pgrep slurp && killall slurp || grimshot --notify copy anything";
            }
          ];
          window = {
            border = 3;
            titlebar = false;
          };
          floating = {
            border = 3;
            titlebar = false;
            criteria = [
              {title = "Picture-in-Picture";}
              {title = "KeePassXC";}
              {app_id = "kitty";}
              {app_id = "org.gnome.Nautilus";}
              {app_id = "org.gnome.TextEditor";}
              {app_id = "org.gnome.FileRoller";}
            ];
          };
          gaps = {
            outer = 20;
            inner = 8;
          };
          colors = {
            background = getColor "base";
            focused = {
              background = getColor "base";
              border = getColor accent;
              childBorder = getColor accent;
              indicator = getColor accent;
              text = getColor "text";
            };
            focusedInactive = {
              background = getColor "mantle";
              border = getColor "overlay0";
              childBorder = getColor "overlay0";
              indicator = getColor "overlay0";
              text = getColor "subtext1";
            };
            unfocused = {
              background = getColor "crust";
              border = getColor "surface0";
              childBorder = getColor "surface0";
              indicator = getColor "surface0";
              text = getColor "subtext0";
            };
            urgent = {
              background = getColor "base";
              border = getColor "yellow";
              childBorder = getColor "yellow";
              indicator = getColor "yellow";
              text = getColor "text";
            };
          };
          bars = lib.mkIf parent.waybar.enable [{command = "waybar";}];
          output = cfg.displays;
        };
        extraConfig = lib.mkIf cfg.isSwayFX ''
          corner_radius 6
          shadows enable
          blur enable
          default_dim_inactive 0.15
          animation_duration_ms ${toString cfg.animationDuration}

          for_window [class=".*"] opacity 0.85

          for_window [app_id="floorp"] opacity 1
          for_window [app_id=org.gnome.Nautilus] border pixel 3
          for_window [app_id=org.gnome.TextEditor] border pixel 3
          for_window [app_id=org.gnome.FileRoller] border pixel 3
        '';
        wrapperFeatures = {
          gtk = true;
        };
      };
    };
  };
}
