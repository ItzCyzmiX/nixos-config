{ pkgs, ... }: {
  # fix fractional scalling on wayland
  home.packages = [
    (pkgs.obsidian.override { commandLineArgs = "--disable-features=WaylandFractionalScaleV1"; })
  ];
}
