{ pkgs, config, ... }:



{
  programs.lf = {
    enable = true;
    settings = {
      editor = "nvim";
    };
    commands = {
      open = ''''${{sudo -E nvim $f}}'';
      mkdir = ''
        ''${{
          printf "Directory Name: "
	  read DIR
	  mkdir $DIR
	}}
      '';
    };
    keybindings = {

      "\\\"" = "";
      o = "";
      c = "mkdir";
      "." = "set hidden!";
      "`" = "mark-load";
      "\\'" = "mark-load";
      "<enter>" = "open";
      
      "g~" = "cd";
      gh = "cd";
      "g/" = "/";
    };


 
  };
}
