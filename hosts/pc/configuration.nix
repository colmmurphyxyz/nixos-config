{
  config,
  pkgs,
  nixpkgs-26-11,
  lib,
  inputs,
  ...
}:
let
  it87 = (
    config.boot.kernelPackages.it87.overrideAttrs (old: {
      src = pkgs.fetchFromGitHub {
        owner = "frankcrawford";
        repo = "it87";
        rev = "bd7a566c8a60fe0308d67e26761e16260368191a";
        hash = "sha256-Xh882j0YK9RF+YqMoP7JydbSLmotxqMTUqF1pjZ6CVE=";
      };
    })
  );
in
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    inputs.home-manager-26-11.nixosModules.default
  ];

  # TEMP
  nixpkgs.overlays = [
    (final: prev: {
      vscode = prev.vscode.overrideAttrs (old: {
        postPatch =
          builtins.replaceStrings
            [ "resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
            [ "resources/app/node_modules.asar.unpacked/@vscode/ripgrep-universal/bin/linux-x64/rg" ]
            old.postPatch;
      });
    })
  ];
  hardware.enableRedistributableFirmware = true;

  boot.extraModulePackages = [
    (config.boot.kernelPackages.rtl88x2bu.overrideAttrs (old: {
      src = pkgs.fetchFromGitHub {
        owner = "RinCat";
        repo = "RTL88x2BU-Linux-Driver";
        rev = "465ae7cb522a382adc85ea5c31f228af8d172148";
        hash = "sha256-+UDY9B6ZjwkDNbVoYhpwAiZ+cLd72/LMp/mQ6LJN5+0=";
      };
    }))
  ];

  # boot.extraModprobeConfig = ''
  #   options it87 ignore_resource_conflict=1
  # '';

  # systemd.services.load-it87 = {
  #   description = "Load the external it87 hardware monitoring driver";
  #   wantedBy = [ "multi-user.target" ];
  #   after = [ "systemd-modules-load.service" ];

  #   serviceConfig = {
  #     Type = "oneshot";
  #     ExecStartPre = "${pkgs.kmod}/bin/modprobe hwmon-vid";
  #     ExecStart = "${pkgs.kmod}/bin/insmod ${it87}/lib/modules/${config.boot.kernelPackages.kernel.modDirVersion}/kernel/drivers/hwmon/it87.ko ignore_resource_conflict=1";
  #     RemainAfterExit = true;
  #   };
  # };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [
    "ntsync"
    "88x2bu"
  ];

  networking.hostName = "leo";
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager = {
    enable = true;
    settings.connection."wifi.powersave" = 2;
    settings.device."wifi.scan-rand-mac-address" = false;
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "ie";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "ie";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  users.users.colm = {
    isNormalUser = true;
    description = "Colm Murphy";
    extraGroups = [
      "libvirtd"
      "networkmanager"
      "wheel"
    ];
    packages = [
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  environment.systemPackages = with pkgs; [
    azahar
    discord
    dnsmasq
    flac
    kdePackages.filelight
    kodi
    libreoffice-qt6-fresh
    nixfmt
    obsidian
    pkgs.gnome-tweaks
    qbittorrent
    spotify
    vlc
    vscode
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
