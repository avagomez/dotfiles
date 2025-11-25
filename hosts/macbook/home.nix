{ config, inputs, pkgs, ... }: 
{
  imports = [
    ../../modules/darwin/home
    ../../modules/common/home
  ];
  home.stateVersion = "25.05";
  home.packages = with pkgs; [

  ];
  programs.home-manager.enable = true;
}
