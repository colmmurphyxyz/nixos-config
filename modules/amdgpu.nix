{
  config,
  lib,
  pkgs,
  ...
}:
{
  boot.kernelModules = [ "amdgpu" ];

  hardware.amdgpu.overdrive.enable = true;
  hardware.graphics.enable = true;

  services.lact.enable = true;

  environment.systemPackages = with pkgs; [
    amdgpu_top
    lact
    libva-utils
    nvtopPackages.amd
    vulkan-tools
  ];

}
