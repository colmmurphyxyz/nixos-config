{ config, pkgs, ... }:
{
  imports = [
    ./features/git.nix
    ./features/htop.nix
    ./features/keybinds
    ./features/vscode
  ];
  programs.home-manager.enable = true;

  home.username = "colm";
  home.homeDirectory = "/home/colm";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
    appimage-run
    eden
    foliate
    lunar-client
    jetbrains.idea
    qbz
  ];

  programs.bash = {
    enable = true;
    bashrcExtra = ''
      eval "$(direnv hook bash)"

      export EDITOR=nvim;
      alias cls='clear';
    '';
  };

  home.file.".bash_profile".text = ''
      # include .profile if it exists
      [[ -f ~/.profile ]] && . ~/.profile

      # include .bashrc if it exists
      [[ -f ~/.bashrc ]] && . ~/.bashrc
  '';

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/colm/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
