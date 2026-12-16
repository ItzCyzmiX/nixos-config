{ ... }: {
  programs.retroarch = {
    enable = true;
    cores = {
      genesis-plus-gx.enable = true;
    };
    settings = {
      video_driver = "vulkan";
    };
  };
}
