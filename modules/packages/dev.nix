{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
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
    neovim
    zed-editor
  ];
}
