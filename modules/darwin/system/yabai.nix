{ config, pkgs, ... }: 
{
  services.yabai = {
    enable = true;
    config = ''
      yabai -m config window_gap 10
      yabai -m config top_padding 20
      yabai -m config bottom_padding 10;
      yabai -m config left_padding 10;
      yabai -m config right_padding 10;
    '';
  };
}
