{pkgs, inputs, config, ...}:

{
  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages."${pkgs.system}".hyprland;
    extraConfig = ''
      exec-once = swww init &
      exec-once = swww img ${config.stylix.image} &
      exec-once = ${pkgs.waybar}/bin/waybar &
    '';
    settings = {
      "plugin:borders-plus-plus" = {
        add_borders = 1;
	"col.border_1" = "rgb(ffffff)";
	"col.border_2" = "rgb(2222ff)";

	border_size_1 = 10;
	border_size_2 = -1;
        natural_round = "yes";
	
      };
      decoration = {
        rounding = 10;
      };

      # --- Keybinds ---
      "$mod" = "SUPER";
      bind = [
        # Utilities
	"$mod, SPACE, exec, rofi -show drun"
        "$mod, ESCAPE, killactive"
	# Focus
	"$mod, left,  movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up,    movefocus, u"
        "$mod, down,  movefocus, d"
        "$mod, h, movefocus, l"
        "$mod, j, movefocus, d"
        "$mod, k, movefocus, u"
        "$mod, l, movefocus, r"
	# Applications
        "$mod, F, exec, firefox"
	"$mod, Return, exec, kitty"
	# Workspaces
	"$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
      ];
      bindm = [
        "$mod, mouse:272, movewindow"
	"$mod, mouse 273, resizewindow"
      ];
    };
  };
}
