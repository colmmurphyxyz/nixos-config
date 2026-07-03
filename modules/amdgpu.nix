{
  config,
  lib,
  pkgs,
  ...
}:
{
  hardware.graphics.enable = true;

  boot.kernelModules = [ "amdgpu" ];

  environment.systemPackages = with pkgs; [
    amdgpu_top 
    libva-utils 
    nvtopPackages.amd 
    vulkan-tools 
  ];

}
