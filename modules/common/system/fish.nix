{...}: {
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
    shellInit = ''
      source (/etc/profiles/per-user/ava/bin/starship init fish --print-full-init | psub)
      zoxide init --cmd cd fish | source
    '';
};

}
