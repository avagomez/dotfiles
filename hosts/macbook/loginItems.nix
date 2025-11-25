{ config, pkgs, ... }:

{
  launchd.user.agents.yabai = {
    enable = true;
    command = "${pkgs.yabai}/bin/yabai";
    serviceConfig = {
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/yabai.log";
      StandardErrorPath = "/tmp/yabai.err";
    };
  };
  launchd.user.agents.skhd = {
    enable = true;
    command = "${pkgs.skhd}/bin/skhd";
    serviceConfig = {
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/skhd.log";
      StandardErrorPath = "/tmp/skhd.err";
    };
  };
}

