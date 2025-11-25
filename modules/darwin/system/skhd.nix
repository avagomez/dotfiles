{ config, pkgs, ... }:
{
  services.skhd = {
    enable = true;
    skhdConfig = ''
  cmd + h : yabai -m window --focus west
  cmd + j : yabai -m window --focus south
  cmd + k : yabai -m window --focus north
  cmd + l : yabai -m window --focus east

  cmd + left  : yabai -m window --focus west
  cmd + down  : yabai -m window --focus south
  cmd + up    : yabai -m window --focus north
  cmd + right : yabai -m window --focus east

  cmd + return : open -a "kitty"
  cmd + f      : open -a "Firefox"
  cmd + escape : yabai -m window --close

  cmd + 1 : yabai -m space --focus 1
  cmd + 2 : yabai -m space --focus 2
  cmd + 3 : yabai -m space --focus 3
  cmd + 4 : yabai -m space --focus 4
  cmd + 5 : yabai -m space --focus 5

  cmd + mouse1 : yabai -m window --move
  cmd + mouse2 : yabai -m window --resize
    '';

  };
}
