{...}: 

{
  programs.waybar = {
    enable = true;
    settings.main = {
      modules-left = ["custom/launcher"];
      modules-center = [ "clock" ];
      modules-right = ["battery"];
      "custom/launcher" = {
        format = " ❆";
	tooltip = false;
	on-click = "rofi -show drun";
      };
      "clock" = {
        format = "{:%A, %B %d @ %I:%M %p}";
	interval = 60;
      };
      "battery" = {
        format = "ꊞ {capacity}%";
	format-charging = "〄 {capacity}%";
	#format-plugged
        #format-discharging
      };
    };
  };
}
