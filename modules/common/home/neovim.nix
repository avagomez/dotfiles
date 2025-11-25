{config, pkgs, ...}:

{
  programs.neovim = {
    enable = true;


    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    extraLuaConfig = ''
      ${builtins.readFile ../../../lua/neovim.lua}
    '';
    plugins = with pkgs.vimPlugins; [
      
    ];
  };
}
