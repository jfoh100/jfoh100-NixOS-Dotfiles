{ config, pkgs, ...}:

{
  home.username = "Joel";
  home.homeDirectory = "/home/Joel";
  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use NixOS btw";
      rm = "rm -i";
      cp = "cp -i";
      mv = "mv -i";
      flake-update = "sudo nix flake update --flake /home/Joel/Nixos-dotfiles";
      nrs = "sudo nixos-rebuild switch --flake /home/Joel/Nixos-dotfiles#nix";
    };
    initExtra = ''
      export PS1='\[\e[96;1m\]\u\[\e[0;38;5;74m\]@\[\e[38;5;74;4;53m\]\h \W\[\e[0m\] \$~ '
    '';
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
    '';
    shellAliases = {
      btw = "echo I use NixOS btw";
      rm = "rm -i";
      cp = "cp -i";
      mv = "mv -i";
      flake-update = "sudo nix flake update --flake /home/Joel/Nixos-dotfiles";
      nrs = "sudo nixos-rebuild switch --flake /home/Joel/Nixos-dotfiles#nix";
    };
  };

  programs.wezterm = {
    enable = true;
    extraConfig = '' 
      return{
      color_scheme = 'Cyberpunk',
      font = wezterm.font('JetBrains Mono'),
      window_background_opacity = 0.9,
      default_prog = {'/run/current-system/sw/bin/fish'},
      }
    '';
  };

  home.file.".config/qtile".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Nixos-dotfiles/HomeManager/HomeManager-dotfiles/qtile";

  home.packages = with pkgs; [
    bat
  ];
}
