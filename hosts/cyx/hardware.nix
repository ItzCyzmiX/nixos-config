{
  pkgs,
  ...
}:

{
  hardware = {
    cpu.amd.updateMicrocode = true;

    enableRedistributableFirmware = true;

    graphics = {
      enable = true;
      enable32Bit = true;
    };

  };
  environment.systemPackages = with pkgs; [
    vulkan-tools
    mesa-demos
    libva-utils
    pciutils
  ];
}
