{ config, pkgs, lib, ... }:
{
  home.file = {
    ".config/helix/" = {
      source = ./.;
      recursive = true;
      force = true;
    };
  };

  home.packages = (with pkgs; [
    steelix
    # Utils
    xxd tree-sitter
    # Steel
    steel # provides: steel cargo-steel-lib forge repl-connect steel-language-server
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
