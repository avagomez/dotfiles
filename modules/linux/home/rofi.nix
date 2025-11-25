{...}:

{
  programs.rofi = {
    enable = true;
#    theme = "gruvbox-dark-hard";
    extraConfig =  {
      modi = "drun,run,window";
      show-icons = true;
      terminal = "kitty";
    };
  };  
}
