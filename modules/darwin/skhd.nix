{ config, pkgs, ... }:
{
  services.skhd = {
    enable = true;
  };
  home.file."dotfiles/skhd/skhdrc".text = ''
    # Mod key = Command
    mod = cmd
  
    # --- Utilities ---
    # mod + space : rofi -show drun          # You can replace with `dmenu` or `open -a ...` on macOS
    mod + escape : yabai -m window --close

    # --- Focus movement ---
    mod + h : yabai -m window --focus west
    mod + j : yabai -m window --focus south
    mod + k : yabai -m window --focus north
    mod + l : yabai -m window --focus east

    mod + left  : yabai -m window --focus west
    mod + down  : yabai -m window --focus south
    mod + up    : yabai -m window --focus north
    mod + right : yabai -m window --focus east

    # --- Applications ---
    mod + return : open -a Terminal
    mod + f      : open -a Firefox

    # --- Workspaces (macOS Spaces) ---
    mod + 1 : yabai -m space --focus 1
    mod + 2 : yabai -m space --focus 2
    mod + 3 : yabai -m space --focus 3
    mod + 4 : yabai -m space --focus 4
    mod + 5 : yabai -m space --focus 5

    # --- Mouse bindings ---
    mod + mouse:1 : yabai -m window --move mouse
    mod + mouse:2 : yabai -m window --resize mouse 
  '';
}
