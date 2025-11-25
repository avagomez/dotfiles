{config, ...}: 

{
  programs.kitty = {
    enable = true;
    extraConfig = ''
      background_opacity 0.8
      confirm_os_window_close 0
  
    '';
  };
}
