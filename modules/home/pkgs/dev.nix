{ pkgs, ... }:

{
  programs.go.enable = true;

  home.packages = with pkgs; [
    # Bun
    bun
    # Rust
    cargo
    clippy
    rust-analyzer
    rustc
    rustfmt
    # Toolchain
    gcc
    git
    # Nix tooling
    nil
    nixd
    nixfmt
    statix
    # Editors
    zed-editor
  ];
  home.sessionVariables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
}
