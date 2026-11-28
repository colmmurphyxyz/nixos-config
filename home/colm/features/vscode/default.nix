{ pkgs, ... }:
let
  other-extensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace [
    {
      name = "vscode-theme-darcula";
      publisher = "rokoroku";
      version = "1.2.3";
      sha256 = "tlI+3DyDPo9tTOVTrEHoOtVTnEYSjgu9wojTXmEvv4E=";
    }
  ];
  keysHandledByNeovim = [
    "b"
    "d"
    "e"
    "h"
    "i"
    "j"
    "k"
    "l"
    "m"
    "o"
    "r"
    "t"
    "u"
    "w"
    "x"
    "y"
    "]"
  ];
in
{
  home.packages = with pkgs; [
    neovim
  ];


  programs.vscode = {
    enable = true;
    profiles.default.extensions =
      with pkgs.vscode-extensions;
      [
        asvetliakov.vscode-neovim
        astro-build.astro-vscode
        dbaeumer.vscode-eslint
        eamodio.gitlens
        esbenp.prettier-vscode
        haskell.haskell
        jnoortheen.nix-ide
        justusadam.language-haskell
      ]
      ++ other-extensions;

    profiles.default.userSettings = {
      "editor.fontFamily" = "'Jetbrains Mono', 'Droid Sans Mono', 'monospace', monospace";
      "extensions.experimental.affinity" = {
        "asvetliakov.vscode-neovim" = 1;
      };
      "git.confirmSync" = false;
      "github.copilot.nextEditSuggestions.enabled" = false;
      "github.copilot.enable" = {
        "*" = false;
        "plaintext" = false;
        "markdown" = false;
        "scminput" = false;
        "rust" = false;
      };
      "haskell.manageHLS" = "PATH";
      "makefile.configureOnOpen" = true;
      "vscode-neovim.ctrlKeysForInsertMode" = keysHandledByNeovim;
      "vscode-neovim.ctrlKeysForNormalMode" = keysHandledByNeovim;
      "workbench.colorTheme" = "Darcula";
      "[nix]"."editor.tabSize" = 2;
    };
  };
}
