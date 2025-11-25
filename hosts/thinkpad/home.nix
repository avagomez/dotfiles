{ config, inputs, pkgs, ... }:

{
  imports = [
    inputs.stylix.homeManagerModules.stylix
    ../../modules/linux/home
    ../../modules/common/home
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
