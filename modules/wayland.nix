{
  ...
}: {
  wayland.windowManager.hyprland = let
    terminal = "foot";
  in {
    enable = true;
    package = null;
    portalPackage = null;
    settings = {
      "$mod" = "SUPER";
      "exec-once" = "bash ~/.config/hypr/start.sh";
      general = {
        border_size = 0;
        gaps_in = 5;
        gaps_out = 5;
      };
      decoration = {
        rounding = 4;
      };
      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
        force_default_wallpaper = 1;
      };
      animations.enabled = true;
      bind = [
        "$mod, F, exec, firefox"
        "$mod, Q, exit"
        "$mod, T, exec, ${terminal}"
        "$mod, Space, exec, rofi -show drun -show-icons"
      ] ++ (
          builtins.concatLists (builtins.genList (i:
            let ws = i + 1;
            in [
              "$mod, code:1${toString i}, workspace, ${toString ws}"
              "$mod SHIFT, code:1${toString i}, movetoworkspace, ${toString ws}"
            ]
          ) 9)
        );
    };
  };
}
