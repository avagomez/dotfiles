{ config, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    # Optional settings:
    clock24 = true;
    terminal = "screen-256color";  # fixes colors in many terminals
    extraConfig = ''
      set -g mouse on
      set -g history-limit 10000
    '';
  };
}
