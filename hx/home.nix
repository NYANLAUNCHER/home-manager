{ config, pkgs, lib, ... }:
{
  #home.file = {
  #  ".config/hx/" = {
  #    source = ./.;
  #    recursive = true;
  #    force = true;
  #  };
  #};

  home.packages = (with pkgs; [
    helix
    # Utils
    xxd tree-sitter
    # Lua
    lua lua-language-server luarocks
    # Nix
    nixd nixdoc
    # C/C++
    clang clang-tools # clangd
    # Rust
    rustc
    cargo
    rust-analyzer
    taplo
    # Personal-Knowledge-Management
    markdown-oxide
    typst tinymist
    # Shell Scripting
    bash-language-server
    checkbashisms
    # CSS
    vscode-css-languageserver
  ]);
}
