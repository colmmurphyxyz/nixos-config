{ config, pkgs, ... }:
{
  imports = [
    ./features/bash
    ./features/git.nix
    ./features/htop.nix
    ./features/keybinds
    ./features/vscode
  ];

  programs.home-manager.enable = true;
  home.username = "colm";
  home.homeDirectory = "/home/colm";

  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    caligula
    foliate
    lunar-client
    jetbrains.idea
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
