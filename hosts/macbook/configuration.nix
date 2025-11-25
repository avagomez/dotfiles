{ pkgs, lib, ... }: 
{
  nixpkgs.config.allowUnfree = true;
  environment.systemPackage = {
    lf
    neovim
    neofetch
    iterm2
  };
  homebrew = {
    enable = true;
    casks = [
      "firefox"
      "spotify"
      "displaylink"
    ];
    brews = [
      "mas" # App Store tool
    ];
    masApps = {
      # App Store apps go here
    };
    onActivation.cleanup = "zap";
  };

  # Tell nix-darwin not to manage itself since using Determinate
  nix.enable = false;
  
  nix.settings.experimental-features = "nix-command flakes";

  # Set Git commit hash for darwin-version
  system.configurationRevision = self.rev or self.dirtyRev or null;
  # User account
  users.users.ava = {
    home = "/Users/ava";
    isNormalUser = true;
  };
  # Darwin state version 
  system.stateVersion = 6;
  # Target architecture
  nixpkgs.hostPlatform = "aarch64-darwin";
}
