{ config, inputs, pkgs, ... }:

{
  imports = [
    ../../modules/linux/home
    ../../modules/darwin/home
    ../../modules/common/home
    inputs.stylix.homeManagerModules.stylix
    # ../../modules/linux/stylix.nix
    # ../../modules/linux/rofi.nix
    # ../../modules/linux/hyprland.nix
    # ../../modules/linux/waybar.nix
    # ../../modules/linux/kitty.nix
    # ../../modules/common/fish.nix
    # ../../modules/common/starship.nix
    # ../../modules/common/tmux.nix
    # ../../modules/common/lf.nix
    # ../../modules/common/neovim.nix
    # ../../modules/common/zoxide.nix
  ];
  home.username = "ava";
  home.homeDirectory = "/home/ava";
  home.stateVersion = "25.05";
  home.packages = with pkgs; [
    kitty
    rofi
    zoxide
    starship
  ];
  home.file = {
  };
  home.sessionVariables = {
    EDITOR = "neovim";
  };

  programs.home-manager.enable = true;
}
